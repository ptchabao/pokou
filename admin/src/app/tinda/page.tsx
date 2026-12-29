"use client"

import * as React from "react"
import { toast } from "sonner"
import { ConsoleShell } from "@/components/console-shell"
import { ReasonDialog } from "@/components/reason-dialog"
import { Fields, Section, act } from "@/components/service-ui"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select"
import { Sheet, SheetContent, SheetDescription, SheetHeader, SheetTitle } from "@/components/ui/sheet"
import { Switch } from "@/components/ui/switch"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { api, when } from "@/lib/api"
import { useApi, useAuth } from "@/lib/auth"
import { openMedia } from "@/lib/download"

type Person = { id: number | null; name: string | null; phone: string | null }
type Overview = {
  modules: { tinda: boolean; tinda_pro: boolean }
  badge_launch_offer: boolean
  counts: Record<string, number>
  held: { currency: string; amount: number }[]
  payouts_due: { currency: string; count: number; amount: number }[]
}
type BadgeRow = {
  id: number; status: string; active: boolean; awaiting_payment: boolean; paid_via: string | null
  passenger_name: string; flight_number: string | null; origin: string; destination: string; flight_date: string
  month: string; user_id: number; phone: string | null; profile_name: string | null; verified_name: string | null
  identity_status: string; identity_front_media_id: number | null; ticket_media_id: number | null; certified: boolean
  review_note: string | null; submitted_at: string
}
type Carrier = {
  id: number; company_name: string; status: string; documents_note: string | null; sales_rep_name: string | null
  lines: string[]; deposit_point: string | null; arrival_agency: string | null; opened: boolean
  trial_until: string | null; paid_until: string | null; user: Person; departures: number; suspended_reason: string | null
}
type Offer = {
  id: number; kind: string; mode: string; origin: string; destination: string; owner_name: string; owner: Person
  departure_date: string; unit_price: number; currency: string; price_unit: string; capacity: number; available: number
  status: string; hidden_by_team: boolean; customs_provision: boolean; commitments_accepted_at: string | null
  counts?: Record<string, number>
}
type Payout = {
  id: number; kind: string; booking_id: number | null; booking_code: string | null; user_id: number | null
  user_name: string | null; phone: string | null; amount: number; currency: string; status: string
  reference: string | null; note: string | null; created_at: string; done_at: string | null; done_by: string | null
}
type Incident = {
  id: number; kind: string; status: string; note: string | null; booking_id: number | null; booking_code: string | null
  reporter: Person; against: Person; resolution: string | null; created_at: string
}
type Booking = {
  id: number; code: string; status: string; escrow_status: string; customs_status: string; currency: string
  amount: number | null; customs_provision: number; declared_value: number; content: string; goods_for_sale: boolean
  weight_kg: number | null; volumetric_weight_kg: number | null; volume_m3: number | null; estimated_weight_kg: number | null
  photo_media_id: number | null; weighed_at: string | null; recipient_name: string; recipient_phone: string | null
  sender: Person; owner: Person | null; contest_reason: string | null; refusal_reason: string | null
  customs_receipt_media_id: number | null; customs_receipt_amount: number | null
  offer: { kind: string; origin: string; destination: string; owner_name: string } | null
  payment: { id: number; status: string; provider: string | null; amount_fcfa: number } | null
  events: { status: string; note: string | null; at: string }[]
  payouts?: Payout[]; incidents?: Incident[]
  settlement?: { commission: number; commission_vat: number; payment_fee: number; net: number; final: boolean }
}
type Traveler = {
  user: Person; cancelled_trips: number; warned_at: string | null; suspended_at: string | null
  suspended_reason: string | null; fees_due: Payout[]
}

/** Montant en unités mineures : centimes d'euro, ou francs CFA. */
const money = (minor: number | null | undefined, currency: string) =>
  minor == null ? "—"
    : currency === "EUR"
      ? new Intl.NumberFormat("fr-FR", { style: "currency", currency: "EUR" }).format(minor / 100)
      : `${new Intl.NumberFormat("fr-FR").format(minor)} FCFA`

const PAYOUT_KINDS: Record<string, string> = {
  CARRIER: "Versement transporteur", TRAVELER: "Versement voyageur", REFUND: "Remboursement expéditeur",
  CUSTOMS: "Provision de douane au voyageur", CUSTOMS_REFUND: "Différence de douane rendue",
  CUSTOMS_DUE: "Complément de douane dû", FEES_DUE: "Frais dus par le voyageur",
}
const INCIDENT_KINDS: Record<string, string> = {
  WEIGHT_CONTEST: "Pesée contestée", TRIP_CANCELLED: "Voyage annulé", DAMAGE: "Colis abîmé", OTHER: "Autre",
}
const ESCROW: Record<string, string> = {
  NONE: "—", HELD: "Retenu", RELEASED: "Libéré (à verser)", PAID_OUT: "Versé", REFUNDED: "Remboursé",
}

async function show(id: number | null) {
  if (!id) return
  try { await openMedia(id) } catch (e) { toast.error((e as Error).message) }
}

export default function TindaPage() {
  const { can } = useAuth()
  const manage = can("tinda.manage")
  const [tab, setTab] = React.useState("overview")

  const overview = useApi<Overview>("/admin/tinda/overview")
  const [badgeStatus, setBadgeStatus] = React.useState("PENDING")
  const badges = useApi<{ items: BadgeRow[] }>(tab === "badges" ? `/admin/tinda/badges?status=${badgeStatus}` : null)
  const carriers = useApi<{ items: Carrier[] }>(tab === "carriers" ? "/admin/tinda/carriers" : null)
  const offers = useApi<{ items: Offer[] }>(tab === "offers" ? "/admin/tinda/offers" : null)
  const [bookingFilter, setBookingFilter] = React.useState("all")
  const bookingPath = bookingFilter === "all" ? "/admin/tinda/bookings"
    : bookingFilter === "HELD" ? "/admin/tinda/bookings?escrow=HELD"
    : bookingFilter === "RECEIPT" ? "/admin/tinda/bookings?customs=RECEIPT"
    : `/admin/tinda/bookings?status=${bookingFilter}`
  const bookings = useApi<{ items: Booking[] }>(tab === "bookings" ? bookingPath : null)
  const [payoutStatus, setPayoutStatus] = React.useState("DUE")
  const payouts = useApi<{ items: Payout[] }>(tab === "payouts" ? `/admin/tinda/payouts?status=${payoutStatus}` : null)
  const incidents = useApi<{ items: Incident[] }>(tab === "incidents" ? "/admin/tinda/incidents?status=all" : null)
  const travelers = useApi<{ items: Traveler[] }>(tab === "incidents" ? "/admin/tinda/travelers" : null)

  const [bookingId, setBookingId] = React.useState<number | null>(null)
  const booking = useApi<Booking>(bookingId ? `/admin/tinda/bookings/${bookingId}` : null)
  const bd = bookingId && booking.data?.id === bookingId ? booking.data : null

  const [dialog, setDialog] = React.useState<{
    title: string; description?: string; confirm: string; optional?: boolean; destructive?: boolean
    run: (reason: string) => Promise<unknown>
  } | null>(null)

  const [carrierForm, setCarrierForm] = React.useState({
    phone: "", company_name: "", documents_note: "", sales_rep_name: "", lines: "Paris → Lomé",
    deposit_point: "", arrival_agency: "",
  })
  const [reference, setReference] = React.useState<Record<number, string>>({})
  const [weight, setWeight] = React.useState("")

  async function toggleModule(slug: "tinda" | "tinda_pro", value: boolean) {
    try {
      await api(`/admin/modules/${slug}`, { method: "PUT", body: { is_enabled: value } })
      toast.success(`${slug === "tinda" ? "Tinda" : "Tinda Pro"} : ${value ? "ouvert" : "fermé"}`)
      overview.reload()
    } catch (e) { toast.error((e as Error).message) }
  }

  function reloadAll() {
    overview.reload(); badges.reload(); carriers.reload(); offers.reload(); bookings.reload()
    payouts.reload(); incidents.reload(); travelers.reload(); booking.reload()
  }

  const ask = (d: NonNullable<typeof dialog>) => setDialog(d)

  return (
    <ConsoleShell title="Tinda" permission="tinda.view">
      <p className="text-sm text-muted-foreground">
        Envoi de colis vers le pays (lot 2). Pokou met en relation et n&apos;est pas transporteur ; l&apos;argent du transport
        est gardé par le prestataire de paiement : chaque versement ou remboursement se fait chez lui, puis se note ici.
      </p>
      <Tabs value={tab} onValueChange={setTab}>
        <TabsList className="flex flex-wrap">
          <TabsTrigger value="overview">Vue d&apos;ensemble</TabsTrigger>
          <TabsTrigger value="badges">Badges Voyageur</TabsTrigger>
          <TabsTrigger value="carriers">Transporteurs Tinda Pro</TabsTrigger>
          <TabsTrigger value="offers">Offres</TabsTrigger>
          <TabsTrigger value="bookings">Colis et pesées</TabsTrigger>
          <TabsTrigger value="payouts">Séquestres et versements</TabsTrigger>
          <TabsTrigger value="incidents">Incidents et suspensions</TabsTrigger>
        </TabsList>

        <TabsContent value="overview" className="flex flex-col gap-4">
          {overview.error && <p className="text-sm text-destructive">{overview.error}</p>}
          {overview.data && (
            <>
              <div className="grid grid-cols-1 gap-4 @xl/main:grid-cols-3">
                <Card>
                  <CardHeader><CardTitle>Module Tinda</CardTitle>
                    <CardDescription>Fermé : aucune tuile ni écran dans l&apos;appli, l&apos;API répond 404.</CardDescription></CardHeader>
                  <CardContent className="flex items-center gap-3">
                    <Switch checked={overview.data.modules.tinda} disabled={!can("modules.manage")}
                      onCheckedChange={(v) => toggleModule("tinda", v)} />
                    <span>{overview.data.modules.tinda ? "Ouvert" : "Fermé"}</span>
                  </CardContent>
                </Card>
                <Card>
                  <CardHeader><CardTitle>Tinda Pro</CardTitle>
                    <CardDescription>Les transporteurs et leurs départs (en plus du module Tinda).</CardDescription></CardHeader>
                  <CardContent className="flex items-center gap-3">
                    <Switch checked={overview.data.modules.tinda_pro} disabled={!can("modules.manage")}
                      onCheckedChange={(v) => toggleModule("tinda_pro", v)} />
                    <span>{overview.data.modules.tinda_pro ? "Ouvert" : "Fermé"}</span>
                  </CardContent>
                </Card>
                <Card>
                  <CardHeader><CardTitle>Premier mois offert</CardTitle>
                    <CardDescription>Badge Voyageur : le premier mois est offert au lancement (CGV E1).</CardDescription></CardHeader>
                  <CardContent className="flex items-center gap-3">
                    <Switch checked={overview.data.badge_launch_offer} disabled={!manage}
                      onCheckedChange={async (v) => {
                        await act("/admin/tinda/settings", { body: { badge_launch_offer: v } }, "Réglage enregistré").catch(() => {})
                        overview.reload()
                      }} />
                    <span>{overview.data.badge_launch_offer ? "Offert" : "Payant"}</span>
                  </CardContent>
                </Card>
              </div>
              <Card>
                <CardHeader><CardTitle>Chiffres</CardTitle></CardHeader>
                <CardContent className="text-sm">
                  <Fields rows={[
                    ["Billets à vérifier", overview.data.counts.badges_pending],
                    ["Transporteurs actifs", overview.data.counts.carriers_active],
                    ["Offres en ligne", overview.data.counts.offers_open],
                    ["Colis", overview.data.counts.bookings],
                    ["Pesées contestées", overview.data.counts.contested],
                    ["Quittances de douane à régulariser", overview.data.counts.customs_receipts],
                    ["Incidents ouverts", overview.data.counts.incidents_open],
                    ["Voyageurs suspendus", overview.data.counts.travelers_suspended],
                    ["Argent retenu (séquestre)", overview.data.held.map((h) => money(h.amount, h.currency)).join(" · ") || "—"],
                    ["Versements à faire", overview.data.payouts_due.map((p) => `${p.count} · ${money(p.amount, p.currency)}`).join(" · ") || "—"],
                  ]} />
                </CardContent>
              </Card>
            </>
          )}
        </TabsContent>

        <TabsContent value="badges" className="flex flex-col gap-3">
          <Select value={badgeStatus} onValueChange={setBadgeStatus}>
            <SelectTrigger className="w-56"><SelectValue /></SelectTrigger>
            <SelectContent>
              <SelectItem value="PENDING">À vérifier</SelectItem>
              <SelectItem value="APPROVED">Validés</SelectItem>
              <SelectItem value="REJECTED">Refusés</SelectItem>
              <SelectItem value="SUSPENDED">Suspendus</SelectItem>
              <SelectItem value="all">Tous</SelectItem>
            </SelectContent>
          </Select>
          <SimpleTable<BadgeRow>
            rows={badges.data?.items ?? null}
            empty="Aucun billet."
            columns={[
              { header: "Voyageur", cell: (b) => <div><div>{b.verified_name ?? b.profile_name ?? "—"}</div><div className="text-xs text-muted-foreground">{b.phone}</div></div> },
              { header: "Billet", cell: (b) => <div><div>{b.passenger_name}</div><div className="text-xs text-muted-foreground">{b.flight_number ?? ""} {b.origin} → {b.destination} · {b.flight_date}</div></div> },
              { header: "Pièce", cell: (b) => <Badge variant={b.identity_status === "APPROVED" || b.certified ? "default" : "outline"}>{b.certified ? "Certifié" : b.identity_status}</Badge> },
              { header: "Statut", cell: (b) => <span>{b.status}{b.paid_via ? ` · ${b.paid_via}` : b.awaiting_payment ? " · à régler" : ""}</span> },
              { header: "", cell: (b) => (
                <div className="flex flex-wrap justify-end gap-2">
                  <Button size="sm" variant="ghost" onClick={() => show(b.ticket_media_id)}>Billet</Button>
                  {b.identity_front_media_id && <Button size="sm" variant="ghost" onClick={() => show(b.identity_front_media_id)}>Pièce</Button>}
                  {manage && b.status === "PENDING" && <>
                    <Button size="sm" variant="outline" onClick={() => ask({
                      title: "Refuser ce billet ?", description: "Le voyageur reçoit ce motif.", confirm: "Refuser", destructive: true,
                      run: (r) => act(`/admin/tinda/badges/${b.id}/review`, { body: { decision: "REJECT", note: r } }, "Billet refusé"),
                    })}>Refuser</Button>
                    <Button size="sm" onClick={() => ask({
                      title: "Valider ce billet ?", optional: true, confirm: "Valider",
                      description: "Nom du billet = nom de la pièce, vol à venir. Premier badge offert au lancement ; sinon le mois se règle sur pokou.app (ou l'App Store sur iPhone).",
                      run: (r) => act(`/admin/tinda/badges/${b.id}/review`, { body: { decision: "APPROVE", note: r || null } }, "Billet validé"),
                    })}>Valider</Button>
                  </>}
                  {manage && b.awaiting_payment && <Button size="sm" variant="outline" onClick={() => ask({
                    title: "Marquer le mois comme réglé ?", optional: true, confirm: "Réglé",
                    description: "Seulement si le voyageur a payé auprès de l'équipe.",
                    run: () => act(`/admin/tinda/badges/${b.id}/mark-paid`, {}, "Badge réglé"),
                  })}>Réglé</Button>}
                </div>
              ) },
            ]}
          />
        </TabsContent>

        <TabsContent value="carriers" className="flex flex-col gap-4">
          {manage && (
            <Card>
              <CardHeader><CardTitle>Ouvrir un espace Tinda Pro</CardTitle>
                <CardDescription>Après que le commercial a vu le RCCM ou le Kbis, l&apos;attestation d&apos;assurance et le contrat signé. 3 mois offerts, puis facturé par le commercial.</CardDescription></CardHeader>
              <CardContent className="grid grid-cols-1 gap-3 @xl/main:grid-cols-2">
                {([
                  ["phone", "Numéro du compte Pokou"], ["company_name", "Société"],
                  ["documents_note", "Pièces vues (« Kbis et assurance vus par Yao »)"], ["sales_rep_name", "Commercial"],
                  ["lines", "Lignes (séparées par des virgules)"], ["deposit_point", "Point de dépôt"], ["arrival_agency", "Agence à l'arrivée"],
                ] as [keyof typeof carrierForm, string][]).map(([k, label]) => (
                  <div key={k} className="flex flex-col gap-1">
                    <Label>{label}</Label>
                    <Input value={carrierForm[k]} onChange={(e) => setCarrierForm({ ...carrierForm, [k]: e.target.value })} />
                  </div>
                ))}
                <div className="flex items-end">
                  <Button onClick={async () => {
                    try {
                      await act("/admin/tinda/carriers", { body: {
                        ...carrierForm, lines: carrierForm.lines.split(",").map((s) => s.trim()).filter(Boolean),
                        sales_rep_name: carrierForm.sales_rep_name || null,
                        deposit_point: carrierForm.deposit_point || null, arrival_agency: carrierForm.arrival_agency || null,
                      } }, "Espace Tinda Pro ouvert")
                      setCarrierForm({ ...carrierForm, phone: "", company_name: "", documents_note: "" })
                      carriers.reload()
                    } catch { /* signalé */ }
                  }}>Ouvrir l&apos;espace</Button>
                </div>
              </CardContent>
            </Card>
          )}
          <SimpleTable<Carrier>
            rows={carriers.data?.items ?? null}
            empty="Aucun transporteur."
            columns={[
              { header: "Société", cell: (c) => <div><div>{c.company_name}</div><div className="text-xs text-muted-foreground">{c.user.phone} · {c.documents_note}</div></div> },
              { header: "Lignes", cell: (c) => c.lines.join(", ") || "—" },
              { header: "Statut", cell: (c) => <Badge variant={c.status === "ACTIVE" ? "default" : "outline"}>{c.status}</Badge> },
              { header: "Abonnement", cell: (c) => <span className="text-xs">offert jusqu&apos;au {when(c.trial_until)}{c.paid_until ? ` · réglé jusqu'au ${when(c.paid_until)}` : ""}</span> },
              { header: "Départs", cell: (c) => c.departures },
              { header: "", cell: (c) => manage && (
                <div className="flex justify-end gap-2">
                  {c.status === "SUSPENDED"
                    ? <Button size="sm" variant="outline" onClick={() => act(`/admin/tinda/carriers/${c.id}/reactivate`, {}, "Réactivé").then(() => carriers.reload()).catch(() => {})}>Réactiver</Button>
                    : <Button size="sm" variant="ghost" onClick={() => ask({
                        title: "Suspendre ce transporteur ?", description: "Son espace disparaît et ses départs en ligne sont masqués.", confirm: "Suspendre", destructive: true,
                        run: (r) => act(`/admin/tinda/carriers/${c.id}/suspend`, { body: { reason: r } }, "Suspendu"),
                      })}>Suspendre</Button>}
                  <Button size="sm" variant="outline" onClick={() => ask({
                    title: "Abonnement réglé jusqu'au…", description: "Date AAAA-MM-JJ de fin de la période payée au commercial.", confirm: "Enregistrer",
                    run: (r) => act(`/admin/tinda/carriers/${c.id}/paid-until`, { body: { paid_until: `${r}T23:59:59` } }, "Abonnement noté"),
                  })}>Abonnement</Button>
                </div>
              ) },
            ]}
          />
        </TabsContent>

        <TabsContent value="offers">
          <SimpleTable<Offer>
            rows={offers.data?.items ?? null}
            empty="Aucune offre."
            columns={[
              { header: "Type", cell: (o) => o.kind === "TRAVELER" ? "Voyageur" : "Transporteur" },
              { header: "Par", cell: (o) => <div><div>{o.owner_name}</div><div className="text-xs text-muted-foreground">{o.owner.phone}</div></div> },
              { header: "Trajet", cell: (o) => `${o.origin} → ${o.destination} · ${o.departure_date}` },
              { header: "Prix", cell: (o) => `${money(o.unit_price, o.currency)} / ${o.price_unit === "M3" ? "m³" : "kg"}` },
              { header: "Colis", cell: (o) => o.counts?.bookings ?? 0 },
              { header: "Statut", cell: (o) => <span>{o.status}{o.hidden_by_team ? " · masquée" : ""}{o.customs_provision ? " · douane" : ""}</span> },
              { header: "", cell: (o) => manage && (
                <div className="flex justify-end gap-2">
                  <Button size="sm" variant="ghost" onClick={() => ask({
                    title: o.hidden_by_team ? "Remettre l'offre en ligne ?" : "Masquer l'offre ?", optional: true, confirm: "Confirmer",
                    run: (r) => act(`/admin/tinda/offers/${o.id}/hide`, { body: { hidden: !o.hidden_by_team, reason: r || null } }, "Fait"),
                  })}>{o.hidden_by_team ? "Remettre" : "Masquer"}</Button>
                  {o.status === "OPEN" && <Button size="sm" variant="outline" onClick={() => ask({
                    title: "Annuler ce voyage ?", destructive: true, confirm: "Annuler le voyage",
                    description: "Chaque expéditeur est remboursé en entier ; un voyageur doit les frais de paiement, puis est averti ou suspendu.",
                    run: (r) => act(`/admin/tinda/offers/${o.id}/cancel`, { body: { reason: r } }, "Voyage annulé"),
                  })}>Annuler</Button>}
                </div>
              ) },
            ]}
          />
        </TabsContent>

        <TabsContent value="bookings" className="flex flex-col gap-3">
          <Select value={bookingFilter} onValueChange={setBookingFilter}>
            <SelectTrigger className="w-64"><SelectValue /></SelectTrigger>
            <SelectContent>
              <SelectItem value="all">Tous les colis</SelectItem>
              <SelectItem value="CONTESTED">Pesées contestées</SelectItem>
              <SelectItem value="HELD">Argent retenu</SelectItem>
              <SelectItem value="RECEIPT">Quittances de douane</SelectItem>
              <SelectItem value="DELIVERED">Remis</SelectItem>
              <SelectItem value="REFUNDED">Remboursés</SelectItem>
            </SelectContent>
          </Select>
          <SimpleTable<Booking>
            rows={bookings.data?.items ?? null}
            empty="Aucun colis."
            onRowClick={(b) => setBookingId(b.id)}
            columns={[
              { header: "Code", cell: (b) => b.code },
              { header: "Expéditeur → destinataire", cell: (b) => `${b.sender.name ?? "—"} → ${b.recipient_name}` },
              { header: "Chez", cell: (b) => b.offer?.owner_name ?? "—" },
              { header: "Poids", cell: (b) => b.weight_kg != null ? `${b.weight_kg} kg` : b.volume_m3 != null ? `${b.volume_m3} m³` : `≈ ${b.estimated_weight_kg} kg` },
              { header: "Montant", cell: (b) => money(b.amount, b.currency) },
              { header: "Statut", cell: (b) => b.status },
              { header: "Séquestre", cell: (b) => ESCROW[b.escrow_status] ?? b.escrow_status },
            ]}
          />
        </TabsContent>

        <TabsContent value="payouts" className="flex flex-col gap-3">
          <Select value={payoutStatus} onValueChange={setPayoutStatus}>
            <SelectTrigger className="w-56"><SelectValue /></SelectTrigger>
            <SelectContent>
              <SelectItem value="DUE">À faire</SelectItem>
              <SelectItem value="DONE">Faits</SelectItem>
              <SelectItem value="all">Tous</SelectItem>
            </SelectContent>
          </Select>
          <p className="text-sm text-muted-foreground">
            Rien n&apos;est viré automatiquement : exécute le mouvement chez le prestataire de paiement, puis note sa référence.
            Les lignes « dû » (frais d&apos;un voyageur, complément de douane) se marquent faites une fois l&apos;argent reçu.
          </p>
          <SimpleTable<Payout>
            rows={payouts.data?.items ?? null}
            empty="Aucun mouvement."
            columns={[
              { header: "Mouvement", cell: (p) => <div><div>{PAYOUT_KINDS[p.kind] ?? p.kind}</div><div className="text-xs text-muted-foreground">{p.note}</div></div> },
              { header: "Colis", cell: (p) => p.booking_code ?? "—" },
              { header: "Personne", cell: (p) => <div><div>{p.user_name ?? "—"}</div><div className="text-xs text-muted-foreground">{p.phone}</div></div> },
              { header: "Montant", cell: (p) => money(p.amount, p.currency) },
              { header: "État", cell: (p) => p.status === "DONE" ? `Fait · ${p.reference} · ${p.done_by ?? ""} · ${when(p.done_at)}` : "À faire" },
              { header: "", cell: (p) => manage && p.status === "DUE" && (
                <div className="flex justify-end gap-2">
                  <Input className="w-40" placeholder="Référence" value={reference[p.id] ?? ""}
                    onChange={(e) => setReference({ ...reference, [p.id]: e.target.value })} />
                  <Button size="sm" disabled={(reference[p.id] ?? "").trim().length < 2} onClick={() =>
                    act(`/admin/tinda/payouts/${p.id}/done`, { body: { reference: reference[p.id] } }, "Mouvement noté")
                      .then(() => { payouts.reload(); overview.reload() }).catch(() => {})}>Fait</Button>
                </div>
              ) },
            ]}
          />
        </TabsContent>

        <TabsContent value="incidents" className="flex flex-col gap-4">
          <SimpleTable<Incident>
            rows={incidents.data?.items ?? null}
            empty="Aucun incident."
            columns={[
              { header: "Incident", cell: (i) => <div><div>{INCIDENT_KINDS[i.kind] ?? i.kind}</div><div className="text-xs text-muted-foreground">{i.note}</div></div> },
              { header: "Colis", cell: (i) => i.booking_code ? <button className="underline" onClick={() => setBookingId(i.booking_id)}>{i.booking_code}</button> : "—" },
              { header: "Mis en cause", cell: (i) => `${i.against.name ?? "—"} ${i.against.phone ?? ""}` },
              { header: "Ouvert", cell: (i) => when(i.created_at) },
              { header: "État", cell: (i) => i.status === "OPEN" ? "Ouvert" : `Résolu · ${i.resolution ?? ""}` },
              { header: "", cell: (i) => manage && i.status === "OPEN" && (
                <Button size="sm" variant="outline" onClick={() => ask({
                  title: "Clore cet incident ?", confirm: "Clore",
                  run: (r) => act(`/admin/tinda/incidents/${i.id}/resolve`, { body: { resolution: r } }, "Incident clos"),
                })}>Clore</Button>
              ) },
            ]}
          />
          <span className="font-medium">Voyageurs : avertissements, suspensions, frais dus</span>
          <SimpleTable<Traveler>
            rows={travelers.data?.items ?? null}
            empty="Aucun dossier."
            columns={[
              { header: "Voyageur", cell: (t) => `${t.user.name ?? "—"} ${t.user.phone ?? ""}` },
              { header: "Voyages annulés", cell: (t) => t.cancelled_trips },
              { header: "Averti", cell: (t) => when(t.warned_at) },
              { header: "Suspendu", cell: (t) => t.suspended_at ? `${when(t.suspended_at)} · ${t.suspended_reason ?? ""}` : "—" },
              { header: "Frais dus", cell: (t) => t.fees_due.map((p) => money(p.amount, p.currency)).join(" · ") || "—" },
              { header: "", cell: (t) => manage && t.user.id && (t.suspended_at
                ? <Button size="sm" variant="outline" onClick={() => act(`/admin/tinda/travelers/${t.user.id}/unsuspend`, {}, "Suspension levée").then(() => travelers.reload()).catch(() => {})}>Lever</Button>
                : <Button size="sm" variant="ghost" onClick={() => ask({
                    title: "Suspendre ce voyageur ?", confirm: "Suspendre", destructive: true,
                    run: (r) => act(`/admin/tinda/travelers/${t.user.id}/suspend`, { body: { reason: r } }, "Voyageur suspendu"),
                  })}>Suspendre</Button>) },
            ]}
          />
        </TabsContent>
      </Tabs>

      <Sheet open={bookingId !== null} onOpenChange={(o) => !o && setBookingId(null)}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-xl">
          <SheetHeader>
            <SheetTitle>{bd?.code ?? "Colis"}</SheetTitle>
            <SheetDescription>{bd ? `${bd.offer?.origin} → ${bd.offer?.destination} · ${bd.offer?.owner_name}` : ""}</SheetDescription>
          </SheetHeader>
          {bd && (
            <div className="flex flex-col gap-4 px-4 pb-6 text-sm">
              <Fields rows={[
                ["Statut", bd.status], ["Séquestre", ESCROW[bd.escrow_status] ?? bd.escrow_status],
                ["Expéditeur", `${bd.sender.name ?? "—"} ${bd.sender.phone ?? ""}`],
                ["Destinataire", `${bd.recipient_name} ${bd.recipient_phone ?? ""}`],
                ["Contenu", `${bd.content} · déclaré ${money(bd.declared_value, bd.currency)}${bd.goods_for_sale ? " · à vendre" : ""}`],
                ["Pesée", bd.weight_kg != null ? `${bd.weight_kg} kg (volumétrique ${bd.volumetric_weight_kg ?? "—"}) · ${when(bd.weighed_at)}` : bd.volume_m3 != null ? `${bd.volume_m3} m³` : "—"],
                ["Transport", money(bd.amount, bd.currency)],
                ["Provision de douane", `${money(bd.customs_provision, bd.currency)} · ${bd.customs_status}`],
                ["Paiement", bd.payment ? `#${bd.payment.id} · ${bd.payment.status} · ${bd.payment.provider ?? ""}` : "—"],
                ...(bd.settlement ? [["Décompte", `commission ${money(bd.settlement.commission, bd.currency)} · TVA ${money(bd.settlement.commission_vat, bd.currency)} · frais ${money(bd.settlement.payment_fee, bd.currency)} · net ${money(bd.settlement.net, bd.currency)}`] as [string, string]] : []),
                ["Contestation", bd.contest_reason], ["Refus", bd.refusal_reason],
              ]} />
              <div className="flex flex-wrap gap-2">
                {bd.photo_media_id && <Button size="sm" variant="outline" onClick={() => show(bd.photo_media_id)}>Photo de la pesée</Button>}
                {bd.customs_receipt_media_id && <Button size="sm" variant="outline" onClick={() => show(bd.customs_receipt_media_id)}>Quittance ({money(bd.customs_receipt_amount, bd.currency)})</Button>}
              </div>
              {manage && (
                <Section title="Actions">
                  <div className="flex flex-wrap gap-2">
                    {bd.escrow_status === "HELD" && <Button size="sm" variant="destructive" onClick={() => ask({
                      title: "Rembourser l'expéditeur en entier ?", destructive: true, confirm: "Rembourser",
                      description: "Transport et provision ; Pokou ne prend rien. Le remboursement devient une ligne à exécuter chez le prestataire.",
                      run: (r) => act(`/admin/tinda/bookings/${bd.id}/refund`, { body: { reason: r } }, "Remboursement inscrit"),
                    })}>Rembourser</Button>}
                    {bd.customs_status === "RECEIPT" && <Button size="sm" onClick={() => ask({
                      title: "Régulariser la provision de douane ?", optional: true, confirm: "Régulariser",
                      description: "Laisse vide pour retenir le montant de la quittance envoyée, ou écris le montant retenu (unités mineures).",
                      run: (r) => act(`/admin/tinda/bookings/${bd.id}/customs/settle`, { body: { receipt_amount: r ? Number(r) : null } }, "Provision régularisée"),
                    })}>Régulariser la douane</Button>}
                  </div>
                  {bd.status === "CONTESTED" && (
                    <div className="flex flex-wrap items-center gap-2">
                      <Input className="w-32" placeholder="Poids corrigé" value={weight} onChange={(e) => setWeight(e.target.value)} />
                      <Button size="sm" variant="outline" onClick={() => ask({
                        title: "Garder la pesée ?", confirm: "Garder",
                        run: (r) => act(`/admin/tinda/bookings/${bd.id}/contest`, { body: { decision: "KEEP", note: r } }, "Pesée gardée"),
                      })}>Garder</Button>
                      <Button size="sm" disabled={!Number(weight.replace(",", "."))} onClick={() => ask({
                        title: `Corriger à ${weight} kg ?`, confirm: "Corriger",
                        run: (r) => act(`/admin/tinda/bookings/${bd.id}/contest`, { body: { decision: "REWEIGH", weight_kg: Number(weight.replace(",", ".")), note: r } }, "Pesée corrigée"),
                      })}>Corriger</Button>
                      <Button size="sm" variant="ghost" onClick={() => ask({
                        title: "Annuler ce colis ?", confirm: "Annuler", destructive: true,
                        run: (r) => act(`/admin/tinda/bookings/${bd.id}/contest`, { body: { decision: "CANCEL", note: r } }, "Colis annulé"),
                      })}>Annuler le colis</Button>
                    </div>
                  )}
                </Section>
              )}
              <Section title="Étapes">
                <ul className="flex flex-col gap-1 text-muted-foreground">
                  {bd.events.map((e, i) => <li key={i}><span className="text-foreground">{e.status}</span> · {when(e.at)}{e.note ? ` — ${e.note}` : ""}</li>)}
                </ul>
              </Section>
              {bd.payouts && bd.payouts.length > 0 && (
                <Section title="Mouvements">
                  <ul className="flex flex-col gap-1">
                    {bd.payouts.map((p) => <li key={p.id}>{PAYOUT_KINDS[p.kind] ?? p.kind} · {money(p.amount, p.currency)} · {p.status === "DONE" ? `fait (${p.reference})` : "à faire"}</li>)}
                  </ul>
                </Section>
              )}
            </div>
          )}
        </SheetContent>
      </Sheet>

      <ReasonDialog
        open={dialog !== null}
        onOpenChange={(o) => !o && setDialog(null)}
        title={dialog?.title ?? ""}
        description={dialog?.description}
        confirm={dialog?.confirm ?? ""}
        optional={dialog?.optional}
        destructive={dialog?.destructive}
        onConfirm={async (r) => { await dialog!.run(r); reloadAll() }}
      />
    </ConsoleShell>
  )
}
