"use client"

import * as React from "react"
import { IconCheck, IconCopy, IconLock, IconPlugConnected, IconRefresh, IconSend } from "@tabler/icons-react"
import { toast } from "sonner"

import { ConsoleShell } from "@/components/console-shell"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Card, CardContent, CardDescription, CardFooter, CardHeader, CardTitle } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Progress } from "@/components/ui/progress"
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select"
import { useApi, useAuth } from "@/lib/auth"
import { api, when } from "@/lib/api"

type Source = "console" | "env" | null
type SecretName = "api_key" | "webhook_secret"
type Field = { label: string; configured: boolean; last4: string | null; source: Source }
type SourceRow = {
  key: string; name: string; period: "day" | "hour"; description: string; columns: string[]
  datasource_id: string | null; rows: number; capacity: number; remaining: number
  last_period: string | null; current: boolean
}
type PilotageStatus = {
  enabled: boolean
  base_url: string
  fields: Record<SecretName, Field>
  webhook_url: string
  updated_at: string | null
  updated_by: string | null
  twilio_configured: boolean
  last_success_at: string | null
  last_attempt_at: string | null
  last_rows_at: string | null
  last_result: { at: string; rows: number; errors: number } | null
  errors: { at: string; source: string | null; message: string }[]
  auth_paused_until: string | null
  full: Record<string, string>
  sources: SourceRow[]
  rotation_soon: boolean
  next_hourly_source: string
  schedule: { source: string; description: string }[]
  backfill_days: number
  open_alerts: number
  open_high_alerts: number
  can_manage: boolean
}
type Severity = "LOW" | "MEDIUM" | "HIGH" | "CRITICAL"
type Signal = {
  id: number; mahizu_id: string; severity: Severity; severity_label: string; signal_type: string | null
  title: string; description: string | null; datasource_id: string | null; monitor_id: string | null
  mahizu_status: string | null; confidence: number | null; mahizu_created_at: string | null
  received_via: "webhook" | "relecture"; received_at: string | null; notified_at: string | null
  handled_at: string | null; handled_by: string | null; handled_note: string | null
}
type SignalPage = { items: Signal[]; total: number; page: number; size: number }
type Rule = {
  key: string; source: string; source_name: string; column: string; condition: string; computed: string
  window: string; severity: Severity; severity_label: string; action: string; why: string
}
type PushResult = {
  enabled: boolean; rows?: number; skipped?: string
  errors?: { source: string; message: string }[]
}

const SECRETS: SecretName[] = ["api_key", "webhook_secret"]
/** Même format que celui que l'API exige. */
const SECRET_RE = /^[A-Za-z0-9_\-.:=+/]{8,255}$/
const SEVERITY_TONE: Record<Severity, "default" | "secondary" | "destructive" | "outline"> = {
  CRITICAL: "destructive", HIGH: "destructive", MEDIUM: "default", LOW: "outline",
}
const SOURCE_LABELS: Record<string, string> = {
  inscriptions_heure: "Inscriptions (heure)",
  inscriptions_jour: "Inscriptions et codes (jour)",
  paiements_jour: "Paiements (jour)",
  activite_jour: "Activité (jour)",
  twilio_jour: "Twilio (jour)",
}

function SourceBadge({ source }: { source: Source }) {
  if (source === "console") return <Badge variant="secondary">Console</Badge>
  if (source === "env") return <Badge variant="outline">Variable d&apos;environnement</Badge>
  return <Badge variant="destructive">Non renseigné</Badge>
}

async function copy(text: string, what: string) {
  try {
    await navigator.clipboard.writeText(text)
    toast.success(`Copié dans le presse-papiers : ${what.toLowerCase()}`)
  } catch { toast.error("Copie impossible : sélectionne le texte à la main") }
}

function ruleText(r: Rule) {
  return [
    `${r.severity_label.toUpperCase()} · source « ${r.source_name} »`,
    `Condition : ${r.condition}`,
    `Fenêtre : ${r.window}`,
    `Calcul : ${r.computed}`,
    `Que faire : ${r.action}`,
  ].join("\n")
}

function StatusCard({ s, onChange }: { s: PilotageStatus; onChange: () => void }) {
  const [busy, setBusy] = React.useState<"test" | "push" | null>(null)
  const [test, setTest] = React.useState<{ ok: boolean; message: string } | null>(null)

  async function runTest() {
    setBusy("test")
    setTest(null)
    try {
      setTest(await api<{ ok: boolean; message: string }>("/admin/pilotage/test", { method: "POST" }))
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(null) }
  }

  async function pushNow() {
    setBusy("push")
    try {
      const r = await api<PushResult>("/admin/pilotage/push", { method: "POST" })
      if (r.skipped) toast.warning(r.skipped)
      else if (r.errors && r.errors.length) toast.error(`${r.rows ?? 0} ligne(s) envoyée(s), ${r.errors.length} erreur(s) : ${r.errors[0].message}`)
      else toast.success(r.rows ? `${r.rows} ligne(s) envoyée(s) à Mahizu` : "Rien à envoyer : tout est à jour")
      onChange()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(null) }
  }

  return (
    <Card>
      <CardHeader>
        <CardTitle className="flex flex-wrap items-center gap-2">
          État du branchement
          {s.enabled
            ? <Badge variant="secondary">Clé configurée : envoi actif</Badge>
            : <Badge variant="destructive">Aucune clé : envoi désactivé</Badge>}
          {!s.twilio_configured && <Badge variant="outline">Twilio non configuré : source Twilio en pause</Badge>}
          {s.open_high_alerts > 0 && <Badge variant="destructive">{s.open_high_alerts} alerte(s) haute(s) à traiter</Badge>}
        </CardTitle>
        <CardDescription>
          Indicateurs agrégés uniquement : aucun numéro, nom, contenu ni adresse IP ne part. Rattrapage des{" "}
          {s.backfill_days} derniers jours au premier envoi. Adresse de l&apos;API : <code>{s.base_url}</code>
        </CardDescription>
      </CardHeader>
      <CardContent className="grid gap-4">
        <div className="grid gap-3 sm:grid-cols-3">
          <div>
            <div className="text-xs text-muted-foreground">Dernier envoi réussi</div>
            <div className="font-semibold">{when(s.last_success_at)}</div>
          </div>
          <div>
            <div className="text-xs text-muted-foreground">Dernière tentative</div>
            <div className="font-semibold">{when(s.last_attempt_at)}</div>
            {s.last_result && (
              <div className="text-xs text-muted-foreground">
                {s.last_result.rows} ligne(s), {s.last_result.errors} erreur(s)
              </div>
            )}
          </div>
          <div>
            <div className="text-xs text-muted-foreground">Dernières lignes remises</div>
            <div className="font-semibold">{when(s.last_rows_at)}</div>
          </div>
        </div>
        {s.auth_paused_until && (
          <p className="rounded-md border border-destructive/40 px-3 py-2 text-sm text-destructive">
            Mahizu a refusé la clé : nouvel essai automatique après {when(s.auth_paused_until)}. Vérifie la clé
            puis « Envoyer maintenant ».
          </p>
        )}
        {s.rotation_soon && (
          <p className="rounded-md border border-amber-500/50 px-3 py-2 text-sm">
            Le 1er janvier, la source par heure passe à « {s.next_hourly_source} » (plafond de 10 000 lignes).
            Recopie les surveillances de la source par heure sur la nouvelle source dès sa création.
          </p>
        )}
        <div className="grid gap-1 text-sm">
          <div className="font-medium">Fréquence d&apos;envoi</div>
          <ul className="list-disc pl-5 text-muted-foreground">
            {s.schedule.map((x) => <li key={x.source}><span className="text-foreground">{x.source}</span> : {x.description}</li>)}
          </ul>
        </div>
        <div className="grid gap-1">
          <div className="text-sm font-medium">Erreurs récentes</div>
          {s.errors.length === 0
            ? <p className="text-sm text-muted-foreground">Aucune.</p>
            : (
              <ul className="grid gap-1 text-sm">
                {s.errors.map((e, i) => (
                  <li key={i} className="rounded border px-2 py-1">
                    <span className="text-muted-foreground">{when(e.at)}</span>
                    {e.source && <> · <Badge variant="outline">{SOURCE_LABELS[e.source] ?? e.source}</Badge></>}
                    {" "}{e.message}
                  </li>
                ))}
              </ul>
            )}
        </div>
        {test && (
          <p className={`rounded-md border px-3 py-2 text-sm ${test.ok ? "border-green-600/40 text-green-700 dark:text-green-400" : "border-destructive/40 text-destructive"}`}
            role="status">
            {test.ok ? "Connexion réussie. " : "Connexion refusée. "}{test.message}
          </p>
        )}
      </CardContent>
      {s.can_manage && (
        <CardFooter className="flex flex-wrap justify-end gap-2">
          <Button variant="outline" disabled={!!busy || !s.enabled} onClick={runTest}
            title="Appelle GET /mahizu/datasources avec la clé enregistrée">
            <IconPlugConnected className="size-4" />{busy === "test" ? "Test…" : "Tester la connexion"}
          </Button>
          <Button disabled={!!busy || !s.enabled} onClick={pushNow}
            title="Envoie tout de suite ce qui est dû et manque encore (sans doublon)">
            <IconSend className="size-4" />{busy === "push" ? "Envoi…" : "Envoyer maintenant"}
          </Button>
        </CardFooter>
      )}
    </Card>
  )
}

function SourcesCard({ s }: { s: PilotageStatus }) {
  return (
    <Card>
      <CardHeader>
        <CardTitle>Sources de données Mahizu</CardTitle>
        <CardDescription>
          Créées une seule fois, retrouvées par leur nom. Chaque ligne porte un identifiant stable : un renvoi ne crée
          jamais de doublon. Plafond du plan gratuit : 10 000 lignes par source.
        </CardDescription>
      </CardHeader>
      <CardContent>
        <SimpleTable<SourceRow>
          rows={s.sources}
          searchable={false}
          empty="Aucune source."
          columns={[
            {
              header: "Source", cell: (r) => (
                <div className="grid gap-0.5">
                  <span className="font-medium">{r.name}</span>
                  <span className="text-xs text-muted-foreground">{r.description}</span>
                  {!r.current && <Badge variant="outline" className="w-fit">Année close</Badge>}
                </div>
              ),
            },
            { header: "Id Mahizu", cell: (r) => r.datasource_id ? <code>{r.datasource_id}</code> : <span className="text-muted-foreground">À créer</span> },
            {
              header: "Lignes", cell: (r) => (
                <div className="grid min-w-36 gap-1">
                  <span>{r.rows.toLocaleString("fr-FR")} / {r.capacity.toLocaleString("fr-FR")}</span>
                  <Progress value={Math.min(100, (100 * r.rows) / r.capacity)} />
                  <span className={`text-xs ${r.remaining < 1000 ? "text-destructive" : "text-muted-foreground"}`}>
                    Reste {r.remaining.toLocaleString("fr-FR")}{s.full[r.key] ? " · source pleine" : ""}
                  </span>
                </div>
              ),
            },
            { header: "Dernière période", cell: (r) => when(r.last_period) },
            {
              header: "Colonnes", cell: (r) => (
                <Button variant="ghost" size="sm" className="h-7 px-2" onClick={() => copy(r.columns.join(","), "Liste des colonnes")}>
                  <IconCopy className="size-4" />{r.columns.length}
                </Button>
              ),
            },
          ]}
        />
      </CardContent>
    </Card>
  )
}

function SettingsCard({ s, onChange }: { s: PilotageStatus; onChange: () => void }) {
  const [values, setValues] = React.useState<Record<SecretName, string>>({ api_key: "", webhook_secret: "" })
  const [busy, setBusy] = React.useState(false)
  const errors: Partial<Record<SecretName, string>> = {}
  for (const k of SECRETS) {
    const v = values[k].trim()
    if (v && !SECRET_RE.test(v)) errors[k] = "8 caractères au moins, sans espace"
  }
  const dirty = SECRETS.some((k) => values[k].trim())

  async function save() {
    setBusy(true)
    try {
      const body: Record<string, unknown> = {}
      for (const k of SECRETS) if (values[k].trim()) body[k] = values[k].trim()
      await api("/admin/pilotage/settings", { method: "PUT", body })
      toast.success("Réglages Mahizu enregistrés : ils valent dès le prochain envoi")
      setValues({ api_key: "", webhook_secret: "" })
      onChange()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  async function clearField(k: SecretName) {
    setBusy(true)
    try {
      await api("/admin/pilotage/settings", { method: "PUT", body: { clear: [k] } })
      toast.success("Valeur de la console effacée : la variable d'environnement reprend la main")
      onChange()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  return (
    <Card>
      <CardHeader>
        <CardTitle>Réglages</CardTitle>
        <CardDescription>
          Clé API : Mahizu › Paramètres › Clés API. Secret du webhook : affiché une seule fois par Mahizu à la création
          du webhook. Laisse un champ vide pour garder la valeur actuelle ; à défaut de valeur ici, les variables
          MAHIZU_PILOTAGE_API_KEY et MAHIZU_PILOTAGE_WEBHOOK_SECRET servent.
          {s.updated_at && <> Modifié le {when(s.updated_at)}{s.updated_by ? ` par ${s.updated_by}` : ""}.</>}
        </CardDescription>
      </CardHeader>
      <CardContent className="grid gap-5">
        {SECRETS.map((k) => {
          const f = s.fields[k]
          return (
            <div key={k} className="grid gap-1.5">
              <div className="flex flex-wrap items-center gap-2">
                <Label htmlFor={k}>{f.label}</Label>
                <Badge variant="outline"><IconLock className="size-3" />Secret</Badge>
                <SourceBadge source={f.source} />
                {f.last4 && <code className="rounded bg-muted px-1.5 py-0.5 text-xs">{f.last4}</code>}
                {f.source === "console" && (
                  <Button size="sm" variant="ghost" className="h-6 px-2 text-xs" disabled={busy}
                    onClick={() => clearField(k)}>Revenir à l&apos;environnement</Button>
                )}
              </div>
              <Input id={k} type="password" autoComplete="off" placeholder={f.configured ? "Inchangé" : "À renseigner"}
                value={values[k]} onChange={(e) => setValues({ ...values, [k]: e.target.value })} />
              {errors[k] && <p className="text-xs text-destructive">{errors[k]}</p>}
            </div>
          )
        })}
      </CardContent>
      <CardFooter className="flex justify-end">
        <Button disabled={busy || !dirty || Object.keys(errors).length > 0} onClick={save}>Enregistrer</Button>
      </CardFooter>
    </Card>
  )
}

function SignalsCard({ canManage, onChange }: { canManage: boolean; onChange: () => void }) {
  const [severity, setSeverity] = React.useState("all")
  const [handled, setHandled] = React.useState("false")
  const [q, setQ] = React.useState("")
  const [page, setPage] = React.useState(1)
  const [busy, setBusy] = React.useState(false)
  const params = new URLSearchParams({ page: String(page), size: "25" })
  if (severity !== "all") params.set("severity", severity)
  if (handled !== "all") params.set("handled", handled)
  if (q.trim()) params.set("q", q.trim())
  const list = useApi<SignalPage>(`/admin/pilotage/signals?${params.toString()}`)

  React.useEffect(() => setPage(1), [severity, handled, q])

  async function handle(sig: Signal) {
    setBusy(true)
    try {
      await api(`/admin/pilotage/signals/${sig.id}/handle`, { method: "POST", body: {} })
      toast.success("Alerte marquée comme traitée")
      list.reload()
      onChange()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  async function replay() {
    setBusy(true)
    try {
      const r = await api<{ ok: boolean; message?: string; fetched?: number; new?: number }>(
        "/admin/pilotage/signals/replay", { method: "POST" })
      if (!r.ok) toast.error(r.message ?? "Relecture impossible")
      else toast.success(`${r.fetched} alerte(s) relue(s) chez Mahizu, ${r.new} nouvelle(s)`)
      list.reload()
      onChange()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  return (
    <Card>
      <CardHeader>
        <CardTitle>Alertes reçues</CardTitle>
        <CardDescription>
          Reçues par le webhook signé, ou rattrapées par la relecture (Mahizu ne renvoie jamais un webhook perdu).
          Les alertes hautes et critiques préviennent l&apos;équipe par notification et push.
        </CardDescription>
      </CardHeader>
      <CardContent>
        {list.error && <p className="text-sm text-destructive">{list.error}</p>}
        <SimpleTable<Signal>
          rows={list.data?.items ?? null}
          page={list.data?.page ?? page}
          total={list.data?.total ?? 0}
          size={25}
          onPage={setPage}
          empty="Aucune alerte."
          toolbar={
            <>
              <Input value={q} onChange={(e) => setQ(e.target.value)} placeholder="Rechercher (titre, description)…" className="h-9 w-64" />
              <Select value={severity} onValueChange={setSeverity}>
                <SelectTrigger className="w-44"><SelectValue /></SelectTrigger>
                <SelectContent>
                  <SelectItem value="all">Toutes gravités</SelectItem>
                  <SelectItem value="CRITICAL">Critique</SelectItem>
                  <SelectItem value="HIGH">Haute</SelectItem>
                  <SelectItem value="MEDIUM">Moyenne</SelectItem>
                  <SelectItem value="LOW">Basse</SelectItem>
                </SelectContent>
              </Select>
              <Select value={handled} onValueChange={setHandled}>
                <SelectTrigger className="w-40"><SelectValue /></SelectTrigger>
                <SelectContent>
                  <SelectItem value="false">À traiter</SelectItem>
                  <SelectItem value="true">Traitées</SelectItem>
                  <SelectItem value="all">Toutes</SelectItem>
                </SelectContent>
              </Select>
              {canManage && (
                <Button variant="outline" size="sm" className="h-9" disabled={busy} onClick={replay}
                  title="GET /mahizu/signals : inscrit les 100 dernières alertes qui manquent">
                  <IconRefresh className="size-4" />Relire chez Mahizu
                </Button>
              )}
            </>
          }
          columns={[
            { header: "Reçue", cell: (sg) => (
              <div className="grid">
                <span>{when(sg.received_at)}</span>
                <span className="text-xs text-muted-foreground">{sg.received_via === "relecture" ? "Relecture" : "Webhook"}</span>
              </div>
            ) },
            { header: "Gravité", cell: (sg) => <Badge variant={SEVERITY_TONE[sg.severity]}>{sg.severity_label}</Badge> },
            { header: "Alerte", cell: (sg) => (
              <div className="grid max-w-md gap-0.5">
                <span className="font-medium">{sg.title}</span>
                {sg.description && <span className="text-xs text-muted-foreground">{sg.description}</span>}
              </div>
            ) },
            { header: "Source / surveillance", cell: (sg) => (
              <span className="text-xs">source {sg.datasource_id ?? "—"} · surveillance {sg.monitor_id ?? "—"}</span>
            ) },
            { header: "Statut Mahizu", cell: (sg) => sg.mahizu_status ?? "—" },
            { header: "Traitée", cell: (sg) => sg.handled_at
              ? <span className="text-xs">{when(sg.handled_at)}{sg.handled_by ? ` · ${sg.handled_by}` : ""}</span>
              : canManage
                ? <Button size="sm" variant="outline" className="h-7" disabled={busy} onClick={() => handle(sg)}>
                    <IconCheck className="size-4" />Marquer comme traitée
                  </Button>
                : <span className="text-xs text-muted-foreground">À traiter</span> },
          ]}
        />
      </CardContent>
    </Card>
  )
}

function RulesCard() {
  const data = useApi<{ rules: Rule[] }>("/admin/pilotage/rules")
  const rules = data.data?.rules ?? []
  return (
    <Card>
      <CardHeader>
        <CardTitle className="flex flex-wrap items-center justify-between gap-2">
          Règles à régler dans Mahizu
          {rules.length > 0 && (
            <Button variant="outline" size="sm" onClick={() => copy(rules.map((r, i) => `${i + 1}. ${ruleText(r)}`).join("\n\n"), "Liste des règles")}>
              <IconCopy className="size-4" />Tout copier
            </Button>
          )}
        </CardTitle>
        <CardDescription>
          Les surveillances se créent uniquement dans Mahizu (section Vigilance) : l&apos;API les refuse. Pokou calcule
          les conditions complètes, minimums de volume compris, dans les colonnes <code>alerte_…</code> (0 ou 1) :
          chaque surveillance guette « &gt; 0 ». Seuils ajustés au volume de fin décembre 2026 ; à régler après le
          premier envoi (rattrapage), pour n&apos;alerter que sur les lignes nouvelles.
        </CardDescription>
      </CardHeader>
      <CardContent className="grid gap-3">
        {data.error && <p className="text-sm text-destructive">{data.error}</p>}
        {rules.map((r, i) => (
          <div key={r.key} className="grid gap-1.5 rounded-md border p-3">
            <div className="flex flex-wrap items-center gap-2">
              <span className="font-semibold">{i + 1}.</span>
              <Badge variant={SEVERITY_TONE[r.severity]}>{r.severity_label}</Badge>
              <span className="text-sm">{r.source_name}</span>
              <code className="rounded bg-muted px-1.5 py-0.5 text-xs">{r.condition}</code>
              <span className="text-xs text-muted-foreground">Fenêtre : {r.window}</span>
              <Button variant="ghost" size="sm" className="ml-auto h-7 px-2" onClick={() => copy(ruleText(r), "Règle")}>
                <IconCopy className="size-4" />Copier
              </Button>
            </div>
            <p className="text-sm text-muted-foreground">{r.computed}</p>
            <p className="text-sm"><span className="font-medium">Que faire : </span>{r.action}</p>
            <p className="text-xs text-muted-foreground">Pourquoi ce seuil : {r.why}</p>
          </div>
        ))}
      </CardContent>
    </Card>
  )
}

export default function PilotagePage() {
  const status = useApi<PilotageStatus>("/admin/pilotage/status")
  const { can } = useAuth()
  const s = status.data
  return (
    <ConsoleShell title="Pilotage Mahizu" permission="pilotage.view">
      <p className="text-sm text-muted-foreground">
        Pokou envoie ses indicateurs d&apos;exploitation agrégés à Mahizu (compte « Pokou Messenger ») ; les
        surveillances réglées dans Mahizu lèvent des alertes, qui reviennent ici par webhook signé. Sans rapport avec
        l&apos;intégration Mahizu de l&apos;application mobile.
      </p>
      {status.error && <p className="text-sm text-destructive">{status.error}</p>}
      {!s && !status.error && <p className="text-sm text-muted-foreground">Chargement…</p>}
      {s && (
        <>
          <StatusCard s={s} onChange={status.reload} />
          <SourcesCard s={s} />
          {s.can_manage && can("pilotage.manage") && <SettingsCard s={s} onChange={status.reload} />}
          <Card>
            <CardHeader>
              <CardTitle>Webhook à déclarer dans Mahizu</CardTitle>
              <CardDescription>
                Mahizu › Paramètres › Clés API › Webhooks, évènement <code>signal.created</code>. Chaque appel est
                vérifié (signature X-MAHIZU-Signature, HMAC-SHA256 du secret) ; une signature absente ou fausse est
                refusée.
                {!s.fields.webhook_secret.configured && " Le secret n'est pas encore saisi : toutes les alertes sont refusées."}
              </CardDescription>
            </CardHeader>
            <CardContent className="flex flex-col gap-2 sm:flex-row sm:items-center">
              <code className="min-w-0 flex-1 break-all rounded bg-muted px-2 py-1.5 text-sm">{s.webhook_url}</code>
              <Button variant="outline" size="sm" onClick={() => copy(s.webhook_url, "Adresse du webhook")}>
                <IconCopy className="size-4" />Copier
              </Button>
            </CardContent>
          </Card>
          <SignalsCard canManage={s.can_manage} onChange={status.reload} />
          <RulesCard />
        </>
      )}
    </ConsoleShell>
  )
}
