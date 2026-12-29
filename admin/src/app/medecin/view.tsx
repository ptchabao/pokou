"use client"

import * as React from "react"
import { IconPlus } from "@tabler/icons-react"
import { toast } from "sonner"
import { ConsoleShell } from "@/components/console-shell"
import { SimpleTable } from "@/components/simple-table"
import { ReasonDialog } from "@/components/reason-dialog"
import { Fields, SearchInput, Section, TeamActions, act } from "@/components/service-ui"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Checkbox } from "@/components/ui/checkbox"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select"
import { Sheet, SheetContent, SheetDescription, SheetHeader, SheetTitle } from "@/components/ui/sheet"
import { useApi, useAuth } from "@/lib/auth"
import { ApiError, fcfa, getToken, when } from "@/lib/api"
import { AUDIT_ACTIONS } from "@/lib/audit-labels"
import { openMedia } from "@/lib/download"
import type { Paged } from "@/lib/types"

type Doctor = {
  id: number; user_id: number; name: string; phone: string | null; specialty: string; country: string
  city: string; quarter: string | null; status: string; status_reason: string | null; ordre_number: string
  commercial_name: string; subscription_state: "OFFERED" | "ACTIVE" | "LATE"; trial_until: string
  paid_until: string | null; subscription_plan: string | null; subscription_ends_at: string; listed: boolean
  created_at: string
}
type DoctorDetail = Doctor & {
  cabinet_name: string | null; address: string; consultation_price: number | null; currency: string
  ordre_verified_at: string; ordre_verified_by: string | null; slot_minutes: number; online_booking_open: boolean
  onboarded_at: string | null; appointments_by_status: Record<string, number>
  pieces: { id: number; kind: string; note: string | null; media_id: number; uploaded_by: string | null; created_at: string }[]
  team_actions: { action: string; actor: string | null; reason: string | null; at: string }[]
}
type Appointment = {
  id: number; doctor_id: number; doctor: string | null; city: string | null; date: string; time: string
  status: string; source: string; moved_count: number; created_at: string
}
type Overview = {
  module_enabled: boolean; module_exists: boolean; countries: string[]
  doctors: { active: number; suspended: number; by_subscription: Record<string, number> }
  appointments_next_7_days: number; prices_fcfa: Record<string, number>
}

export const SPECIALTIES: Record<string, string> = {
  GENERALIST: "Médecin généraliste", PEDIATRICIAN: "Pédiatre", GYNECOLOGIST: "Gynécologue", DENTIST: "Dentiste",
  OPHTHALMOLOGIST: "Ophtalmologue", CARDIOLOGIST: "Cardiologue", DERMATOLOGIST: "Dermatologue", ENT: "ORL", OTHER: "Autre",
}
const SUBSCRIPTION: Record<string, { label: string; variant: "secondary" | "default" | "destructive" }> = {
  OFFERED: { label: "Offert (3 mois)", variant: "secondary" },
  ACTIVE: { label: "Actif", variant: "default" },
  LATE: { label: "En retard", variant: "destructive" },
}
const APPOINTMENT_STATUS: Record<string, string> = {
  BOOKED: "Réservé", CANCELLED_PATIENT: "Annulé par le patient", CANCELLED_DOCTOR: "Annulé par le cabinet", NO_SHOW: "Absent",
}
const PLANS: Record<string, string> = { MONTHLY: "Mensuel", YEARLY: "Annuel" }

const EMPTY = {
  phone: "", display_name: "", specialty: "GENERALIST", ordre_number: "", ordre_card_seen: false, commercial_name: "",
  cabinet_name: "", address: "", quarter: "", city: "", country: "TG", latitude: "", longitude: "", consultation_price: "",
}

function SubscriptionBadge({ state }: { state: string }) {
  const s = SUBSCRIPTION[state]
  return s ? <Badge variant={s.variant}>{s.label}</Badge> : <Badge variant="outline">{state}</Badge>
}

async function uploadPiece(doctorId: number, file: File, kind: string, note: string) {
  const form = new FormData()
  form.append("file", file)
  form.append("kind", kind)
  if (note) form.append("note", note)
  const token = getToken()
  const response = await fetch(`${process.env.NEXT_PUBLIC_API_BASE ?? ""}/api/v1/admin/medecin/doctors/${doctorId}/pieces`, {
    method: "POST", body: form, headers: token ? { Authorization: `Bearer ${token}` } : {},
  })
  if (!response.ok) {
    let message = `Erreur ${response.status}`
    try { const body = await response.json(); if (typeof body.detail === "string") message = body.detail } catch {}
    throw new ApiError(response.status, message)
  }
}

export function MedecinView({ tab }: { tab: "doctors" | "appointments" | "subscriptions" }) {
  const { can } = useAuth()
  const manage = can("medecin.manage")
  const overview = useApi<Overview>("/admin/medecin/overview")

  const [q, setQ] = React.useState("")
  const [status, setStatus] = React.useState("all")
  const [sub, setSub] = React.useState(tab === "subscriptions" ? "LATE" : "all")
  const [page, setPage] = React.useState(1)
  const dp = new URLSearchParams({ page: String(page), size: "25" })
  if (q) dp.set("q", q)
  if (status !== "all") dp.set("status", status)
  if (sub !== "all") dp.set("subscription", sub)
  const doctors = useApi<Paged<Doctor>>(tab !== "appointments" ? `/admin/medecin/doctors?${dp}` : null)

  const [astatus, setAstatus] = React.useState("all")
  const [apage, setApage] = React.useState(1)
  const ap = new URLSearchParams({ page: String(apage), size: "25" })
  if (astatus !== "all") ap.set("status", astatus)
  const appointments = useApi<Paged<Appointment>>(tab === "appointments" ? `/admin/medecin/appointments?${ap}` : null)

  const [doctorId, setDoctorId] = React.useState<number | null>(null)
  const detail = useApi<DoctorDetail>(doctorId ? `/admin/medecin/doctors/${doctorId}` : null)
  const dd = doctorId && detail.data?.id === doctorId ? detail.data : null

  const [creating, setCreating] = React.useState<typeof EMPTY | null>(null)
  const [busy, setBusy] = React.useState(false)
  const [pending, setPending] = React.useState<"deactivate" | "reactivate" | null>(null)
  const [payment, setPayment] = React.useState<{ plan: string; reference: string } | null>(null)
  const [link, setLink] = React.useState<string | null>(null)
  const [piece, setPiece] = React.useState<{ file: File | null; kind: string; note: string } | null>(null)

  function reload() { detail.reload(); doctors.reload(); overview.reload() }

  async function create() {
    if (!creating) return
    setBusy(true)
    try {
      const created = await act<{ id: number }>("/admin/medecin/doctors", {
        body: {
          ...creating,
          cabinet_name: creating.cabinet_name || null, quarter: creating.quarter || null,
          latitude: creating.latitude ? Number(creating.latitude) : null,
          longitude: creating.longitude ? Number(creating.longitude) : null,
          consultation_price: creating.consultation_price ? Number(creating.consultation_price) : null,
        },
      }, "Agenda ouvert : 3 mois offerts")
      setCreating(null)
      doctors.reload(); overview.reload()
      setDoctorId(created.id)
    } catch { /* déjà signalé */ } finally { setBusy(false) }
  }

  async function makeLink(plan: string) {
    if (!dd) return
    try {
      const r = await act<{ payment_url: string | null; error: string | null }>(
        `/admin/medecin/doctors/${dd.id}/payment-link`, { body: { plan } }, "Lien de paiement créé")
      if (r.payment_url) setLink(r.payment_url)
      else if (r.error) toast.error(r.error)
      detail.reload()
    } catch { /* déjà signalé */ }
  }

  const title = { doctors: "Médecins", appointments: "Rendez-vous", subscriptions: "Abonnements" }[tab]
  const ov = overview.data

  return (
    <ConsoleShell title={`Honam Médecin · ${title}`} permission="medecin.view"
      actions={manage && tab === "doctors" ? (
        <Button size="sm" onClick={() => setCreating({ ...EMPTY })}><IconPlus className="size-4" />Ouvrir un agenda</Button>
      ) : undefined}>
      <div className="flex flex-col gap-3">
        {ov && (
          <div className="flex flex-wrap items-center gap-2 text-sm">
            {ov.module_enabled
              ? <Badge>Service ouvert</Badge>
              : <Badge variant="outline">Service fermé — s&apos;ouvre dans Modules (honam_medecin)</Badge>}
            <span className="text-muted-foreground">
              {ov.doctors.active} médecin(s) actif(s) · {ov.appointments_next_7_days} rendez-vous dans les 7 jours ·
              Afrique seulement ({ov.countries.length} pays, pas d&apos;Europe : HDS)
            </span>
          </div>
        )}
        <p className="text-sm text-muted-foreground">
          Données de santé : la console ne montre jamais un patient, un proche ni un numéro — seulement le médecin, la date, l&apos;état et la source d&apos;un rendez-vous.
        </p>

        {tab !== "appointments" && (
          <>
            <div className="flex flex-wrap items-center gap-2">
              <SearchInput placeholder="Nom, ville, n° d'Ordre, téléphone…" onSearch={(v) => { setQ(v); setPage(1) }} />
              <Select value={status} onValueChange={(v) => { setStatus(v); setPage(1) }}>
                <SelectTrigger className="w-44"><SelectValue /></SelectTrigger>
                <SelectContent>
                  <SelectItem value="all">Tous</SelectItem>
                  <SelectItem value="ACTIVE">Actifs</SelectItem>
                  <SelectItem value="SUSPENDED">Désactivés</SelectItem>
                </SelectContent>
              </Select>
              <Select value={sub} onValueChange={(v) => { setSub(v); setPage(1) }}>
                <SelectTrigger className="w-44"><SelectValue /></SelectTrigger>
                <SelectContent>
                  <SelectItem value="all">Tout abonnement</SelectItem>
                  <SelectItem value="OFFERED">Offert</SelectItem>
                  <SelectItem value="ACTIVE">Actif</SelectItem>
                  <SelectItem value="LATE">En retard</SelectItem>
                </SelectContent>
              </Select>
            </div>
            {tab === "subscriptions" && ov && (
              <p className="text-sm text-muted-foreground">
                CGV C10 : 3 mois offerts, puis {fcfa(ov.prices_fcfa.MONTHLY)} par mois ou {fcfa(ov.prices_fcfa.YEARLY)} par an, payés par le lien que le commercial envoie. Dans l&apos;appli : l&apos;état seulement, ni prix ni paiement.
              </p>
            )}
            {doctors.error && <p className="text-sm text-destructive">{doctors.error}</p>}
            <SimpleTable rows={doctors.data?.items ?? null} page={page} total={doctors.data?.total} size={25} onPage={setPage}
              onRowClick={(d) => setDoctorId(d.id)} empty="Aucun médecin." illustration="honam"
              columns={[
                { header: "Médecin", cell: (d) => (
                  <div className="flex flex-col"><span className="font-medium">{d.name}</span>
                    <span className="text-xs text-muted-foreground">{SPECIALTIES[d.specialty] ?? d.specialty} · {[d.quarter, d.city, d.country].filter(Boolean).join(", ")}</span></div>
                ) },
                { header: "N° d'Ordre", cell: (d) => d.ordre_number },
                { header: "Commercial", cell: (d) => d.commercial_name },
                { header: "Abonnement", cell: (d) => (
                  <div className="flex flex-col"><SubscriptionBadge state={d.subscription_state} />
                    <span className="text-xs text-muted-foreground">jusqu&apos;au {when(d.subscription_ends_at)}</span></div>
                ) },
                { header: "Recherche", cell: (d) => d.listed ? "Visible" : <span className="text-destructive">Masqué</span> },
                { header: "Statut", cell: (d) => d.status === "ACTIVE" ? <Badge variant="secondary">Actif</Badge> : <Badge variant="destructive">Désactivé</Badge> },
              ]} />
          </>
        )}

        {tab === "appointments" && (
          <>
            <Select value={astatus} onValueChange={(v) => { setAstatus(v); setApage(1) }}>
              <SelectTrigger className="w-56"><SelectValue /></SelectTrigger>
              <SelectContent>
                <SelectItem value="all">Tous les états</SelectItem>
                {Object.entries(APPOINTMENT_STATUS).map(([k, v]) => <SelectItem key={k} value={k}>{v}</SelectItem>)}
              </SelectContent>
            </Select>
            {appointments.error && <p className="text-sm text-destructive">{appointments.error}</p>}
            <SimpleTable rows={appointments.data?.items ?? null} page={apage} total={appointments.data?.total} size={25} onPage={setApage}
              empty="Aucun rendez-vous." illustration="honam"
              columns={[
                { header: "N°", cell: (a) => `#${a.id}` },
                { header: "Médecin", cell: (a) => <button className="underline" onClick={() => setDoctorId(a.doctor_id)}>{a.doctor ?? "—"}</button> },
                { header: "Ville", cell: (a) => a.city ?? "—" },
                { header: "Date (heure du cabinet)", cell: (a) => `${new Date(a.date + "T00:00").toLocaleDateString("fr-FR")} · ${a.time}` },
                { header: "Source", cell: (a) => a.source === "ONLINE" ? "Réservé sur Pokou" : "Pris par téléphone" },
                { header: "État", cell: (a) => <span>{APPOINTMENT_STATUS[a.status] ?? a.status}{a.moved_count ? ` · déplacé ${a.moved_count}×` : ""}</span> },
                { header: "Créé le", cell: (a) => when(a.created_at) },
              ]} />
          </>
        )}
      </div>

      <Sheet open={doctorId !== null} onOpenChange={(o) => !o && setDoctorId(null)}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-lg">
          <SheetHeader>
            <SheetTitle>{dd?.name ?? "Médecin"}</SheetTitle>
            <SheetDescription>{dd ? `${SPECIALTIES[dd.specialty] ?? dd.specialty} · ${dd.city}, ${dd.country}` : ""}</SheetDescription>
          </SheetHeader>
          {dd ? (
            <div className="flex flex-col gap-4 px-4 pb-6 text-sm">
              <div className="flex items-center gap-2">
                {dd.status === "ACTIVE" ? <Badge variant="secondary">Actif</Badge> : <Badge variant="destructive">Désactivé</Badge>}
                <SubscriptionBadge state={dd.subscription_state} />
              </div>
              {dd.status_reason && <p className="text-destructive">{dd.status_reason}</p>}
              <Fields rows={[
                ["Téléphone du compte", dd.phone],
                ["N° d'Ordre", dd.ordre_number],
                ["Carte de l'Ordre vue", `${when(dd.ordre_verified_at)} · par ${dd.commercial_name}${dd.ordre_verified_by ? ` (saisi par ${dd.ordre_verified_by})` : ""}`],
                ["Cabinet", [dd.cabinet_name, dd.address, dd.quarter].filter(Boolean).join(" · ")],
                ["Consultation", dd.consultation_price !== null ? `${new Intl.NumberFormat("fr-FR").format(dd.consultation_price)} ${dd.currency === "XOF" || dd.currency === "XAF" ? "FCFA" : dd.currency}` : "—"],
                ["Durée d'une consultation", `${dd.slot_minutes} min`],
                ["Réservation en ligne", dd.online_booking_open ? "Ouverte" : "Fermée par le médecin"],
                ["Espace ouvert par le médecin", dd.onboarded_at ? when(dd.onboarded_at) : "Pas encore"],
                ["Offert jusqu'au", when(dd.trial_until)],
                ["Payé jusqu'au", dd.paid_until ? `${when(dd.paid_until)} (${PLANS[dd.subscription_plan ?? ""] ?? "—"})` : "—"],
                ["Dans la recherche", dd.listed ? "Oui" : <span className="text-destructive">Non</span>],
              ]} />
              <Section title="Rendez-vous">
                {Object.keys(dd.appointments_by_status).length === 0 ? <span className="text-muted-foreground">Aucun.</span> : (
                  <div className="flex flex-wrap gap-3">
                    {Object.entries(dd.appointments_by_status).map(([s, n]) => <span key={s}>{APPOINTMENT_STATUS[s] ?? s} : <span className="tabular-nums">{n}</span></span>)}
                  </div>
                )}
              </Section>
              <Section title="Pièces du dossier">
                {dd.pieces.length === 0 ? <span className="text-muted-foreground">Aucune pièce versée.</span> : dd.pieces.map((p) => (
                  <span key={p.id} className="flex flex-wrap items-center gap-2">
                    <Button size="sm" variant="link" className="h-auto px-0" onClick={() => openMedia(p.media_id).catch((e) => toast.error((e as Error).message))}>
                      {p.kind === "ORDRE_CARD" ? "Carte de l'Ordre" : "Autre pièce"}
                    </Button>
                    <span className="text-muted-foreground">{p.note ? `« ${p.note} » · ` : ""}{p.uploaded_by ?? "—"} · {when(p.created_at)}</span>
                  </span>
                ))}
                {manage && <Button size="sm" variant="outline" className="self-start" onClick={() => setPiece({ file: null, kind: "ORDRE_CARD", note: "" })}>Verser une pièce</Button>}
              </Section>
              <Section title="Actions de l'équipe">
                <TeamActions items={dd.team_actions} labels={AUDIT_ACTIONS} />
              </Section>
              {manage && (
                <div className="flex flex-col gap-2">
                  <div className="flex flex-wrap gap-2">
                    <Button variant="outline" onClick={() => makeLink("MONTHLY")}>Lien de paiement mensuel</Button>
                    <Button variant="outline" onClick={() => makeLink("YEARLY")}>Lien de paiement annuel</Button>
                    <Button variant="ghost" onClick={() => setPayment({ plan: "MONTHLY", reference: "" })}>Enregistrer un paiement reçu</Button>
                  </div>
                  <div className="flex flex-wrap gap-2">
                    {dd.status === "ACTIVE"
                      ? <Button variant="destructive" onClick={() => setPending("deactivate")}>Désactiver l&apos;agenda</Button>
                      : <Button variant="outline" onClick={() => setPending("reactivate")}>Réactiver l&apos;agenda</Button>}
                  </div>
                </div>
              )}
            </div>
          ) : (
            <p className="px-4 text-sm text-muted-foreground">{detail.error ?? "Chargement…"}</p>
          )}
        </SheetContent>
      </Sheet>

      <ReasonDialog open={pending !== null} onOpenChange={(o) => !o && setPending(null)}
        title={pending === "deactivate" ? "Désactiver cet agenda ?" : "Réactiver cet agenda ?"}
        description={pending === "deactivate"
          ? "La fiche sort de la recherche, l'espace médecin disparaît, et les rendez-vous à venir sont annulés : chaque patient est prévenu."
          : "La fiche revient dans la recherche si l'abonnement est à jour ; l'espace médecin réapparaît."}
        confirm={pending === "deactivate" ? "Désactiver" : "Réactiver"} destructive={pending === "deactivate"}
        onConfirm={async (reason) => {
          if (!dd || !pending) return
          await act(`/admin/medecin/doctors/${dd.id}/${pending}`, { body: { reason } },
            pending === "deactivate" ? "Agenda désactivé" : "Agenda réactivé")
          reload()
        }} />

      <Dialog open={payment !== null} onOpenChange={(o) => !o && setPayment(null)}>
        <DialogContent>
          <DialogHeader>
            <DialogTitle>Enregistrer un paiement reçu</DialogTitle>
            <DialogDescription>Paiement reçu hors du lien (virement…). L&apos;abonnement est prolongé à partir de l&apos;échéance en cours.</DialogDescription>
          </DialogHeader>
          {payment && (
            <div className="flex flex-col gap-3">
              <Select value={payment.plan} onValueChange={(plan) => setPayment({ ...payment, plan })}>
                <SelectTrigger><SelectValue /></SelectTrigger>
                <SelectContent>
                  <SelectItem value="MONTHLY">Un mois</SelectItem>
                  <SelectItem value="YEARLY">Un an</SelectItem>
                </SelectContent>
              </Select>
              <div className="flex flex-col gap-1">
                <Label htmlFor="pay-ref">Référence du paiement</Label>
                <Input id="pay-ref" maxLength={80} value={payment.reference} onChange={(e) => setPayment({ ...payment, reference: e.target.value })} />
              </div>
            </div>
          )}
          <DialogFooter>
            <Button variant="outline" onClick={() => setPayment(null)}>Annuler</Button>
            <Button disabled={!payment || payment.reference.trim().length < 3 || !dd} onClick={async () => {
              if (!payment || !dd) return
              try {
                await act(`/admin/medecin/doctors/${dd.id}/payments`, { body: { plan: payment.plan, reference: payment.reference.trim() } }, "Paiement enregistré")
                setPayment(null); reload()
              } catch { /* déjà signalé */ }
            }}>Enregistrer</Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>

      <Dialog open={link !== null} onOpenChange={(o) => !o && setLink(null)}>
        <DialogContent>
          <DialogHeader>
            <DialogTitle>Lien de paiement</DialogTitle>
            <DialogDescription>À envoyer au médecin (SMS, WhatsApp, e-mail). L&apos;abonnement est prolongé à la confirmation du paiement.</DialogDescription>
          </DialogHeader>
          <Input readOnly value={link ?? ""} onFocus={(e) => e.currentTarget.select()} />
          <DialogFooter>
            <Button onClick={() => { if (link) navigator.clipboard?.writeText(link).then(() => toast.success("Lien copié")) }}>Copier</Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>

      <Dialog open={piece !== null} onOpenChange={(o) => !o && setPiece(null)}>
        <DialogContent>
          <DialogHeader>
            <DialogTitle>Verser une pièce au dossier</DialogTitle>
            <DialogDescription>Photo de la carte de l&apos;Ordre ou autre justificatif. Visible de l&apos;équipe seule.</DialogDescription>
          </DialogHeader>
          {piece && (
            <div className="flex flex-col gap-3">
              <Select value={piece.kind} onValueChange={(kind) => setPiece({ ...piece, kind })}>
                <SelectTrigger><SelectValue /></SelectTrigger>
                <SelectContent>
                  <SelectItem value="ORDRE_CARD">Carte de l&apos;Ordre</SelectItem>
                  <SelectItem value="OTHER">Autre pièce</SelectItem>
                </SelectContent>
              </Select>
              <Input type="file" accept="image/*,application/pdf" onChange={(e) => setPiece({ ...piece, file: e.target.files?.[0] ?? null })} />
              <Input placeholder="Note (facultative)" maxLength={200} value={piece.note} onChange={(e) => setPiece({ ...piece, note: e.target.value })} />
            </div>
          )}
          <DialogFooter>
            <Button variant="outline" onClick={() => setPiece(null)}>Annuler</Button>
            <Button disabled={!piece?.file || !dd || busy} onClick={async () => {
              if (!piece?.file || !dd) return
              setBusy(true)
              try {
                await uploadPiece(dd.id, piece.file, piece.kind, piece.note.trim())
                toast.success("Pièce versée au dossier")
                setPiece(null); detail.reload()
              } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
            }}>Verser</Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>

      <Dialog open={creating !== null} onOpenChange={(o) => !o && setCreating(null)}>
        <DialogContent className="max-h-[90vh] overflow-y-auto">
          <DialogHeader>
            <DialogTitle>Ouvrir l&apos;agenda d&apos;un médecin</DialogTitle>
            <DialogDescription>Au cabinet, avec le commercial. Le médecin doit déjà avoir installé Pokou avec son numéro. 3 mois offerts dès l&apos;ouverture. Afrique seulement.</DialogDescription>
          </DialogHeader>
          {creating && (
            <div className="grid grid-cols-2 gap-3">
              {([
                ["phone", "Téléphone du compte Pokou", 1], ["country", "Pays (TG, CI…)", 1],
                ["display_name", "Nom affiché (Dr …)", 2], ["ordre_number", "N° d'inscription à l'Ordre", 1],
                ["commercial_name", "Commercial présent", 1], ["cabinet_name", "Nom du cabinet", 2],
                ["address", "Adresse du cabinet", 2], ["quarter", "Quartier", 1], ["city", "Ville", 1],
                ["latitude", "Latitude", 1], ["longitude", "Longitude", 1],
                ["consultation_price", "Prix de la consultation", 2],
              ] as [Exclude<keyof typeof EMPTY, "ordre_card_seen" | "specialty">, string, number][]).map(([key, label, span]) => (
                <div key={key} className={`flex flex-col gap-1 ${span === 2 ? "col-span-2" : ""}`}>
                  <Label htmlFor={`md-${key}`}>{label}</Label>
                  <Input id={`md-${key}`} value={creating[key]} maxLength={key === "country" ? 2 : 255}
                    onChange={(e) => setCreating({ ...creating, [key]: key === "country" ? e.target.value.toUpperCase() : e.target.value })} />
                </div>
              ))}
              <div className="col-span-2 flex flex-col gap-1">
                <Label>Spécialité</Label>
                <Select value={creating.specialty} onValueChange={(specialty) => setCreating({ ...creating, specialty })}>
                  <SelectTrigger><SelectValue /></SelectTrigger>
                  <SelectContent>
                    {Object.entries(SPECIALTIES).map(([k, v]) => <SelectItem key={k} value={k}>{v}</SelectItem>)}
                  </SelectContent>
                </Select>
              </div>
              <div className="col-span-2 flex items-center gap-2">
                <Checkbox id="md-seen" checked={creating.ordre_card_seen} onCheckedChange={(v) => setCreating({ ...creating, ordre_card_seen: v === true })} />
                <Label htmlFor="md-seen">J&apos;ai vu la carte de l&apos;Ordre originale au cabinet</Label>
              </div>
            </div>
          )}
          <DialogFooter>
            <Button variant="outline" onClick={() => setCreating(null)}>Annuler</Button>
            <Button disabled={busy || !creating || !creating.ordre_card_seen || !creating.phone || creating.display_name.length < 3
              || creating.ordre_number.length < 3 || creating.commercial_name.length < 2 || creating.address.length < 3
              || creating.city.length < 2 || creating.country.length !== 2
              || (creating.latitude !== "" && isNaN(Number(creating.latitude))) || (creating.longitude !== "" && isNaN(Number(creating.longitude)))
              || (creating.consultation_price !== "" && isNaN(Number(creating.consultation_price)))}
              onClick={create}>Ouvrir l&apos;agenda</Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>
    </ConsoleShell>
  )
}
