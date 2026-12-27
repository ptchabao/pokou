"use client"

import * as React from "react"
import Link from "next/link"
import { toast } from "sonner"
import {
  IconArrowsSort,
  IconChartPie,
  IconCircleCheck,
  IconDeviceMobileMessage,
  IconDownload,
  IconUserExclamation,
} from "@tabler/icons-react"

import { ConsoleShell } from "@/components/console-shell"
import { SimpleTable } from "@/components/simple-table"
import { ReasonDialog } from "@/components/reason-dialog"
import { Fields, SearchInput, Section, act } from "@/components/service-ui"
import { ProgressRow, StatWidget } from "@/components/widgets"
import { Alert, AlertDescription, AlertTitle } from "@/components/ui/alert"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Card, CardContent } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select"
import { Sheet, SheetContent, SheetDescription, SheetHeader, SheetTitle } from "@/components/ui/sheet"
import { useApi, useAuth } from "@/lib/auth"
import { api, when } from "@/lib/api"
import { downloadFile } from "@/lib/download"
import {
  OTP_STATUS_LABELS, OutcomeBadge, OtpStatusBadge, PURPOSE_LABELS, REFUSAL_LABELS, REQUESTED_LABELS, channelLabel,
  type JournalBounds, type OtpDetail, type OtpRow,
} from "@/lib/otp"

type Summary = JournalBounds & {
  today: number
  last_7d: number
  sent_7d: number
  verified_7d: number
  verification_rate_7d: number | null
  phones_7d: number
  phones_verified_7d: number
  phone_verification_rate_7d: number | null
  blocked_at_signup: number
  blocked_min_requests: number
  channels_7d: Record<string, number>
  refusals_7d: Record<string, number>
  countries: string[]
}

type TwilioReport = {
  phone: string
  checked_at: string
  messages: {
    sid: string; status?: string | null; error_code?: number | null; error_message?: string | null
    date_sent?: string | null; date_created?: string | null; from?: string | null; lookup_error?: string
  }[]
  verify_checked: boolean
  verify_attempts: {
    sid: string; verification_sid: string | null; date_created: string | null; channel: string | null
    conversion_status: string | null; status: string | null; error_code: number | string | null; carrier: string | null
  }[]
  verify_error: string | null
}

const SORTS: Record<string, string> = {
  last_request: "Dernière demande",
  requests_total: "Demandes (90 j)",
  requests_7d: "Demandes (7 j)",
  requests_24h: "Demandes (24 h)",
  wrong_codes: "Codes faux",
  status: "Statut du compte",
  name: "Nom",
  phone: "Numéro",
}

const nf = new Intl.NumberFormat("fr-FR")
const pct = (v: number | null) => (v == null ? "—" : `${Math.round(v * 100)} %`)
const day = (iso: string | null) =>
  iso ? new Intl.DateTimeFormat("fr-FR", { dateStyle: "long" }).format(new Date(iso.endsWith("Z") ? iso : iso + "Z")) : null

/** « Codes de connexion » : combien de codes chaque numéro a demandés, par
 *  quel canal ils sont partis, ce qu'ils sont devenus, et si le compte est
 *  allé au bout de l'inscription. Aucun code n'est jamais affiché : le
 *  serveur ne le garde pas. */
export default function OtpCodesPage() {
  const { can } = useAuth()
  const [q, setQ] = React.useState("")
  const [status, setStatus] = React.useState("all")
  const [country, setCountry] = React.useState("all")
  const [minRequests, setMinRequests] = React.useState("")
  const [blockedOnly, setBlockedOnly] = React.useState(false)
  const [dateFrom, setDateFrom] = React.useState("")
  const [dateTo, setDateTo] = React.useState("")
  const [sort, setSort] = React.useState("last_request")
  const [dir, setDir] = React.useState<"asc" | "desc">("desc")
  const [page, setPage] = React.useState(1)
  const [selected, setSelected] = React.useState<string | null>(null)
  const [unblocking, setUnblocking] = React.useState(false)
  const [twilio, setTwilio] = React.useState<TwilioReport | null>(null)
  const [twilioBusy, setTwilioBusy] = React.useState(false)
  const [exporting, setExporting] = React.useState(false)

  // Lien direct depuis la fiche Utilisateur : /codes/?phone=+228…
  React.useEffect(() => {
    const phone = new URLSearchParams(window.location.search).get("phone")
    if (phone) setSelected(phone)
  }, [])
  React.useEffect(() => setTwilio(null), [selected])

  const filters = new URLSearchParams()
  if (q) filters.set("q", q)
  if (status !== "all") filters.set("status", status)
  if (country !== "all") filters.set("country", country)
  if (Number(minRequests) > 0) filters.set("min_requests", String(Number(minRequests)))
  if (blockedOnly) filters.set("locked", "true")
  if (dateFrom) filters.set("date_from", dateFrom)
  if (dateTo) filters.set("date_to", dateTo)
  filters.set("sort", sort)
  filters.set("dir", dir)
  const listParams = new URLSearchParams(filters)
  listParams.set("page", String(page))
  listParams.set("size", "25")

  const summary = useApi<Summary>("/admin/otp/summary")
  const list = useApi<{ items: OtpRow[]; total: number } & JournalBounds>(`/admin/otp/numbers?${listParams}`)
  const detail = useApi<OtpDetail>(selected ? `/admin/otp/numbers/${encodeURIComponent(selected)}` : null)
  const d = selected && detail.data?.phone === selected ? detail.data : null

  function refresh() { summary.reload(); list.reload(); detail.reload() }
  function filter(fn: () => void) { fn(); setPage(1) }

  function showBlocked() {
    filter(() => {
      setStatus("not_activated")
      setMinRequests(String(summary.data?.blocked_min_requests ?? 3))
      setSort("requests_total")
      setDir("desc")
    })
  }

  async function lookupTwilio() {
    if (!selected) return
    setTwilioBusy(true)
    try {
      setTwilio(await api<TwilioReport>(`/admin/otp/numbers/${encodeURIComponent(selected)}/twilio`))
    } catch (e) {
      toast.error((e as Error).message)
    } finally {
      setTwilioBusy(false)
    }
  }

  async function exportCsv() {
    setExporting(true)
    try {
      await downloadFile(`/admin/otp/export.csv?${filters}`, "pokou-codes-connexion.csv")
    } catch (e) {
      toast.error((e as Error).message)
    } finally {
      setExporting(false)
    }
  }

  const s = summary.data
  const channels = s ? Object.entries(s.channels_7d).sort((a, b) => b[1] - a[1]) : []
  const bounds = s ?? list.data

  return (
    <ConsoleShell title="Codes de connexion" permission="otp.view"
      actions={can("otp.view") && <Button variant="outline" disabled={exporting} onClick={exportCsv}><IconDownload /> Exporter (CSV)</Button>}>
      {bounds && (
        <Alert>
          <AlertTitle>Les comptes ne remontent qu&apos;à la mise en service du journal</AlertTitle>
          <AlertDescription>
            {bounds.journal_started_at
              ? <>Le journal compte chaque demande (canal, réponse de Twilio, refus) depuis le {day(bounds.journal_started_at)}.</>
              : <>Le journal n&apos;a encore enregistré aucune demande.</>}
            {bounds.backfilled_since && (
              <> Avant, les codes repris de l&apos;ancien historique (depuis le {day(bounds.backfilled_since)}) ne disent que la
                date et si le code a été utilisé : le canal et les demandes refusées sont inconnus.</>
            )}
            {" "}Conservation : {bounds.retention_days} jours.
          </AlertDescription>
        </Alert>
      )}
      {summary.error && <p className="text-sm text-destructive">{summary.error}</p>}
      <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
        <StatWidget label="Codes demandés aujourd'hui" icon={IconDeviceMobileMessage} tone="primary"
          value={s ? nf.format(s.today) : "…"} hint={s ? `${nf.format(s.last_7d)} sur 7 jours` : undefined} />
        <StatWidget label="Taux de vérification (7 j)" icon={IconCircleCheck} tone="success"
          value={s ? pct(s.phone_verification_rate_7d) : "…"}
          hint={s ? `des numéros · ${nf.format(s.verified_7d)} codes vérifiés sur ${nf.format(s.sent_7d)} envoyés (${pct(s.verification_rate_7d)})` : undefined} />
        <button type="button" className="text-left" onClick={showBlocked}>
          <StatWidget label="Bloqués à l'inscription" icon={IconUserExclamation} tone="danger"
            value={s ? nf.format(s.blocked_at_signup) : "…"}
            badge={s && s.blocked_at_signup > 0 ? <Badge variant="destructive">Voir la liste</Badge> : undefined}
            hint={s ? `au moins ${s.blocked_min_requests} demandes, compte non activé (90 j)` : undefined} />
        </button>
        <Card className="gap-0 py-0">
          <CardContent className="flex flex-col gap-3 px-[15px] py-[22px]">
            <div className="flex items-center gap-2 text-sm font-semibold">
              <IconChartPie className="size-4 text-primary" /> Répartition par canal (7 j)
            </div>
            {channels.length === 0
              ? <span className="text-sm text-muted-foreground">Aucune demande.</span>
              : channels.map(([channel, n]) => (
                <ProgressRow key={channel} label={channelLabel(channel)} value={n} total={s?.last_7d ?? 0} />
              ))}
          </CardContent>
        </Card>
      </div>

      <div className="flex flex-col gap-3">
      <div className="flex flex-wrap items-end gap-2">
        <div className="grid gap-1">
          <Label className="text-xs text-muted-foreground">Recherche</Label>
          <SearchInput className="w-56" placeholder="Numéro ou nom…" onSearch={(v) => filter(() => setQ(v))} />
        </div>
        <div className="grid gap-1">
          <Label className="text-xs text-muted-foreground">Statut du compte</Label>
          <Select value={status} onValueChange={(v) => filter(() => setStatus(v))}>
            <SelectTrigger className="w-48"><SelectValue /></SelectTrigger>
            <SelectContent>
              <SelectItem value="all">Tous les statuts</SelectItem>
              <SelectItem value="not_activated">Non activés (jamais inscrit ou inscrit)</SelectItem>
              {Object.entries(OTP_STATUS_LABELS).map(([k, v]) => <SelectItem key={k} value={k}>{v}</SelectItem>)}
            </SelectContent>
          </Select>
        </div>
        <div className="grid gap-1">
          <Label className="text-xs text-muted-foreground">Pays (indicatif)</Label>
          <Select value={country} onValueChange={(v) => filter(() => setCountry(v))}>
            <SelectTrigger className="w-32"><SelectValue /></SelectTrigger>
            <SelectContent>
              <SelectItem value="all">Tous</SelectItem>
              {(s?.countries ?? []).map((c) => <SelectItem key={c} value={c}>{c}</SelectItem>)}
            </SelectContent>
          </Select>
        </div>
        <div className="grid gap-1">
          <Label htmlFor="min-req" className="text-xs text-muted-foreground">Au moins N demandes</Label>
          <Input id="min-req" type="number" min={1} className="w-28" value={minRequests}
            onChange={(e) => filter(() => setMinRequests(e.target.value))} />
        </div>
        <div className="grid gap-1">
          <Label htmlFor="from" className="text-xs text-muted-foreground">Du</Label>
          <Input id="from" type="date" className="w-40" value={dateFrom} onChange={(e) => filter(() => setDateFrom(e.target.value))} />
        </div>
        <div className="grid gap-1">
          <Label htmlFor="to" className="text-xs text-muted-foreground">Au</Label>
          <Input id="to" type="date" className="w-40" value={dateTo} onChange={(e) => filter(() => setDateTo(e.target.value))} />
        </div>
        <div className="grid gap-1">
          <Label className="text-xs text-muted-foreground">Tri</Label>
          <div className="flex gap-1">
            <Select value={sort} onValueChange={(v) => filter(() => setSort(v))}>
              <SelectTrigger className="w-44"><SelectValue /></SelectTrigger>
              <SelectContent>
                {Object.entries(SORTS).map(([k, v]) => <SelectItem key={k} value={k}>{v}</SelectItem>)}
              </SelectContent>
            </Select>
            <Button variant="outline" size="icon" aria-label={dir === "desc" ? "Décroissant" : "Croissant"}
              title={dir === "desc" ? "Décroissant" : "Croissant"}
              onClick={() => filter(() => setDir(dir === "desc" ? "asc" : "desc"))}>
              <IconArrowsSort className={dir === "asc" ? "rotate-180" : undefined} />
            </Button>
          </div>
        </div>
        <Button variant={blockedOnly ? "default" : "outline"} onClick={() => filter(() => setBlockedOnly(!blockedOnly))}>
          Verrouillés ou limités
        </Button>
      </div>
      {list.error && <p className="text-sm text-destructive">{list.error}</p>}
      <SimpleTable
        rows={list.data?.items ?? null}
        onRowClick={(r) => setSelected(r.phone)}
        page={page} total={list.data?.total} size={25} onPage={setPage}
        empty="Aucun numéro ne correspond."
        columns={[
          { header: "Numéro", cell: (r) => <span className="font-medium tabular-nums">{r.phone}</span> },
          { header: "Nom", cell: (r) => r.full_name ?? <span className="text-muted-foreground">—</span> },
          { header: "Statut du compte", cell: (r) => (
            <span className="flex items-center gap-1">
              <OtpStatusBadge status={r.status} />
              {r.is_store_review_account && <Badge variant="outline">Démo</Badge>}
            </span>
          ) },
          { header: "24 h", className: "text-right tabular-nums", cell: (r) => r.requests_24h },
          { header: "7 j", className: "text-right tabular-nums", cell: (r) => r.requests_7d },
          { header: "90 j", className: "text-right tabular-nums", cell: (r) => r.requests_total },
          { header: "Dernière demande", cell: (r) => when(r.last_request_at) },
          { header: "Dernier canal", cell: (r) => channelLabel(r.last_channel) },
          { header: "Dernier résultat", cell: (r) => (
            <span className="flex flex-col gap-0.5">
              <OutcomeBadge outcome={r.last_outcome} />
              {r.last_refusal_reason && <span className="text-xs text-muted-foreground">{REFUSAL_LABELS[r.last_refusal_reason] ?? r.last_refusal_reason}</span>}
              {r.last_send_ok === false && <span className="text-xs text-destructive">Twilio a refusé l&apos;envoi</span>}
            </span>
          ) },
          { header: "Codes faux", className: "text-right tabular-nums", cell: (r) => r.wrong_codes },
          { header: "Verrouillage", cell: (r) => r.locked
            ? <span className="text-destructive">Oui, jusqu&apos;à {when(r.locked_until)}</span>
            : r.rate_limited
              ? <span className="text-destructive">Limite, jusqu&apos;à {when(r.rate_limited_until)}</span>
              : <span className="text-muted-foreground">Non</span> },
        ]}
      />
      </div>

      <Sheet open={selected !== null} onOpenChange={(o) => !o && setSelected(null)}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-xl">
          <SheetHeader>
            <SheetTitle className="tabular-nums">{selected}</SheetTitle>
            <SheetDescription>{d ? (d.account?.full_name ?? d.status_label) : "Codes de connexion"}</SheetDescription>
          </SheetHeader>
          {d ? (
            <div className="flex flex-col gap-4 px-4 pb-6 text-sm">
              <div className="flex flex-wrap items-center gap-2">
                <OtpStatusBadge status={d.status} />
                {d.lock.locked && <Badge variant="destructive">Verrouillé jusqu&apos;à {when(d.lock.locked_until)}</Badge>}
                {d.lock.rate_limited && <Badge variant="destructive">Limite atteinte jusqu&apos;à {when(d.lock.rate_limited_until)}</Badge>}
              </div>
              {d.summary && (
                <Fields rows={[
                  ["Demandes", `${d.summary.requests_24h} en 24 h · ${d.summary.requests_7d} en 7 j · ${d.summary.requests_total} en 90 j`],
                  ["Codes vérifiés", String(d.summary.verified)],
                  ["Demandes refusées", String(d.summary.refused)],
                  ["Codes faux", `${d.summary.wrong_codes} (${d.lock.recent_failures} ces 15 dernières minutes)`],
                ]} />
              )}
              <Section title="Compte">
                {d.account ? (
                  <>
                    <Fields rows={[
                      ["Créé le", when(d.account.created_at)],
                      ["Vu le", when(d.account.last_seen_at)],
                      ["Nom affiché", d.account.has_name ? "Oui" : "Non"],
                      ["Conditions acceptées", d.account.terms_accepted_at ? when(d.account.terms_accepted_at) : "Non"],
                      ["Date de naissance", d.account.has_birth_date ? "Donnée" : "Non"],
                      ["Photo", d.account.has_avatar ? "Oui" : "Non"],
                      ["Appareils (notifications)", String(d.account.devices)],
                    ]} />
                    <p className="text-xs text-muted-foreground">
                      « Activé » : nom affiché et conditions acceptées, la règle qui fait sortir l&apos;appli de l&apos;écran
                      d&apos;inscription. « Actif » : vu ces 7 derniers jours.
                    </p>
                    {can("users.view") && (
                      <Link href="/users/" className="text-primary hover:underline">Ouvrir les Utilisateurs</Link>
                    )}
                  </>
                ) : (
                  <span className="text-muted-foreground">Aucun compte : ce numéro n&apos;a jamais validé de code.</span>
                )}
              </Section>
              <Section title="Actions">
                <div className="flex flex-wrap gap-2">
                  <Button variant="outline" disabled={twilioBusy} onClick={lookupTwilio}>
                    {twilioBusy ? "Lecture chez Twilio…" : "Voir chez Twilio"}
                  </Button>
                  {can("otp.manage") && (
                    <Button variant="outline" onClick={() => setUnblocking(true)}>Débloquer ce numéro</Button>
                  )}
                </div>
                <p className="text-xs text-muted-foreground">
                  « Voir chez Twilio » relit l&apos;état de remise de chaque envoi de ce numéro (aucun appel automatique).
                  « Débloquer » lève la limite de demandes et le verrouillage : les codes en cours ne valent plus, la
                  personne peut en redemander un tout de suite. Le journal est conservé.
                </p>
              </Section>
              {twilio && <TwilioSection report={twilio} />}
              <Section title={`Chronologie (${d.events.length})`}>
                {d.events.length === 0 ? (
                  <span className="text-muted-foreground">Aucune demande de code depuis la mise en service du journal.</span>
                ) : (
                  <ol className="flex flex-col gap-2">
                    {d.events.map((e) => (
                      <li key={e.id} className="rounded-md border p-2">
                        <div className="flex flex-wrap items-center justify-between gap-2">
                          <span className="font-medium">{when(e.created_at)}</span>
                          <OutcomeBadge outcome={e.outcome} />
                        </div>
                        <div className="mt-1 text-muted-foreground">
                          {channelLabel(e.channel_used)}
                          {e.requested_channel && <> · demandé : {REQUESTED_LABELS[e.requested_channel] ?? e.requested_channel}</>}
                          {" · "}{PURPOSE_LABELS[e.purpose] ?? e.purpose}
                        </div>
                        {e.refusal_reason && <div className="text-destructive">{REFUSAL_LABELS[e.refusal_reason] ?? e.refusal_reason}</div>}
                        {e.send_ok === false && <div className="text-destructive">Envoi refusé par Twilio</div>}
                        {e.error && <div className="text-xs break-words text-muted-foreground">{e.error}</div>}
                        <div className="text-xs text-muted-foreground">
                          {e.wrong_attempts > 0 && <>{e.wrong_attempts} code{e.wrong_attempts > 1 ? "s" : ""} faux · </>}
                          {e.verified_at && <>vérifié le {when(e.verified_at)} · </>}
                          {e.provider_sid && <span className="font-mono">{e.provider_sid}</span>}
                          {e.backfilled && <> · repris de l&apos;ancien historique</>}
                        </div>
                        {(e.ip || e.client_kind) && (
                          <div className="text-xs text-muted-foreground break-words">
                            {e.client_kind === "web" ? "Web" : e.client_kind === "app" ? "Appli" : e.client_kind}
                            {e.ip && <> · IP <span className="font-mono">{e.ip}</span></>}
                            {e.user_agent && <> · {e.user_agent}</>}
                          </div>
                        )}
                      </li>
                    ))}
                  </ol>
                )}
              </Section>
            </div>
          ) : (
            <p className="px-4 text-sm text-muted-foreground">{detail.error ?? "Chargement…"}</p>
          )}
        </SheetContent>
      </Sheet>
      <ReasonDialog open={unblocking} onOpenChange={setUnblocking}
        title="Débloquer ce numéro ?"
        description="La limite de demandes et le verrouillage sont levés ; les codes en cours ne valent plus. Le motif part au journal d'audit."
        confirm="Débloquer"
        onConfirm={async (reason) => {
          await act(`/admin/otp/numbers/${encodeURIComponent(selected ?? "")}/unblock`, { body: { reason } },
            "Numéro débloqué : la personne peut redemander un code")
          refresh()
        }} />
    </ConsoleShell>
  )
}

const DELIVERY: Record<string, string> = {
  delivered: "Remis", undelivered: "Non remis", failed: "Échec", sent: "Envoyé (sans accusé)", queued: "En file",
  accepted: "Accepté", sending: "En cours", read: "Lu", canceled: "Annulé", receiving: "En réception", received: "Reçu",
}

function TwilioSection({ report }: { report: TwilioReport }) {
  return (
    <Section title={`Chez Twilio (relu ${when(report.checked_at)})`}>
      {report.messages.length === 0 && !report.verify_checked && (
        <span className="text-muted-foreground">Aucun envoi Twilio identifié dans le journal pour ce numéro.</span>
      )}
      {report.messages.length > 0 && (
        <div className="flex flex-col gap-1">
          <span className="text-xs font-semibold text-muted-foreground uppercase">Messages (SMS POKOU)</span>
          {report.messages.map((m) => (
            <div key={m.sid} className="rounded-md border p-2">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <span className="font-mono text-xs">{m.sid}</span>
                {m.lookup_error
                  ? <Badge variant="outline">Illisible</Badge>
                  : <Badge variant={m.status === "delivered" ? "secondary" : m.status === "undelivered" || m.status === "failed" ? "destructive" : "default"}>
                    {DELIVERY[m.status ?? ""] ?? m.status ?? "—"}
                  </Badge>}
              </div>
              <div className="text-xs text-muted-foreground">
                {m.lookup_error ?? <>
                  {m.date_sent ?? m.date_created ?? ""}
                  {m.from && <> · expéditeur {m.from}</>}
                  {m.error_code && <> · erreur {m.error_code}{m.error_message ? ` (${m.error_message})` : ""}</>}
                </>}
              </div>
            </div>
          ))}
        </div>
      )}
      {report.verify_checked && (
        <div className="flex flex-col gap-1">
          <span className="text-xs font-semibold text-muted-foreground uppercase">Tentatives Verify</span>
          {report.verify_error && <span className="text-destructive">{report.verify_error}</span>}
          {!report.verify_error && report.verify_attempts.length === 0 && (
            <span className="text-muted-foreground">Twilio ne rend aucune tentative pour ce numéro.</span>
          )}
          {report.verify_attempts.map((a) => (
            <div key={a.sid} className="rounded-md border p-2">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <span>{a.date_created ?? "—"} · {a.channel ?? "?"}</span>
                <Badge variant={a.status === "delivered" ? "secondary" : a.status === "undelivered" || a.status === "failed" ? "destructive" : "default"}>
                  {DELIVERY[a.status ?? ""] ?? a.status ?? "—"}
                </Badge>
              </div>
              <div className="text-xs text-muted-foreground">
                {a.conversion_status === "converted" ? "Code saisi" : "Code non saisi"}
                {a.carrier && <> · opérateur {a.carrier}</>}
                {a.error_code && <> · erreur {a.error_code}</>}
              </div>
            </div>
          ))}
        </div>
      )}
    </Section>
  )
}
