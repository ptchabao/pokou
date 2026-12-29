"use client"

import * as React from "react"
import Link from "next/link"
import { ConsoleShell } from "@/components/console-shell"
import { SimpleTable } from "@/components/simple-table"
import { ReasonDialog } from "@/components/reason-dialog"
import { Fields, Section, act } from "@/components/service-ui"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Card, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { Checkbox } from "@/components/ui/checkbox"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Sheet, SheetContent, SheetDescription, SheetHeader, SheetTitle } from "@/components/ui/sheet"
import { Textarea } from "@/components/ui/textarea"
import { useApi, useAuth } from "@/lib/auth"
import { fcfa, when } from "@/lib/api"

/** Honam Livraison (lot 2) : envois, séquestres, versements, incidents.
 *  Le module s'ouvre depuis « Modules » (honam_livraison) et pays par pays
 *  (« Pays ») ; ici, on exploite. Aucun versement n'est automatique : chaque
 *  virement se fait chez le prestataire, puis se trace ici avec sa référence. */

type Shipment = {
  id: number; kind: string; country: string; status: string; escrow_status: string
  held_amount: number; total: number; course_price: number; large_fee: number; service_fee: number
  item_price: number; commission: number; payment_fee: number; courier_due: number; seller_due: number
  refund_due: number; seller_debt: number; distance_km: number | null; credits: number
  sender: string | null; recipient: string | null; seller: string | null; courier: string | null
  payment_id: number | null; created_at: string; paid_at: string | null; delivered_at: string | null
  settled_at: string | null
}
type Payout = {
  id: number; shipment_id: number; role: string; amount: number; beneficiary: string | null
  wallet_phone: string | null; status: string; reference: string | null; sent_at: string | null
  sent_by: string | null; created_at: string
}
type Incident = {
  id: number; shipment_id: number; reporter: string | null; reporter_role: string; kind: string
  note: string | null; status: string; resolution: string | null; counted_as_default: boolean
  resolved_by: string | null; resolved_at: string | null; created_at: string
}
type Detail = Shipment & {
  pickup_address: string; dropoff_address: string | null; size: string; content: string
  refusal_reason: string | null; refusal_note: string | null; rating: number | null; cancel_reason: string | null
  events: { status: string; note: string | null; actor: string | null; at: string }[]
  payouts: Payout[]; incidents: Incident[]
}
type Summary = {
  module_enabled: boolean; shipments: Record<string, number>
  escrow: Record<string, { count: number; amount: number }>
  payouts_due: Record<string, { count: number; amount: number }>
  incidents_open: number; service_fees: number; commissions: number
  refused_at_pickup: number; returned_absent: number
}

const STATUS: Record<string, string> = {
  AWAITING_RECIPIENT: "Position du destinataire", AWAITING_PAYMENT: "À payer", SEARCHING: "Recherche d'un coursier",
  ASSIGNED: "Coursier en route", PICKED_UP: "En livraison", DELIVERED: "Livré", CANCELLED: "Annulé",
  REFUSED_PICKUP: "Refusé au retrait", REFUSED_DELIVERY: "Article refusé", RETURNING: "Retour en cours",
  RETURNED: "Revenu (absent)",
}
const ESCROW: Record<string, string> = {
  NONE: "Non payé", HELD: "Retenu", RELEASED: "Libéré", REFUNDED: "Remboursé", SPLIT: "Partagé",
}
const ROLE: Record<string, string> = { COURIER: "Coursier", SELLER: "Vendeur", REFUND: "Remboursement" }
const KIND: Record<string, string> = { COLIS: "Colis", ASSIME: "Achat Assimé", GROCERY: "Grocery" }
const INCIDENT: Record<string, string> = {
  DAMAGED: "Colis abîmé", NOT_DELIVERED: "Non remis", WRONG_CODE: "Code erroné", LATE: "Retard",
  FORBIDDEN: "Contenu interdit", BEHAVIOUR: "Comportement", OTHER: "Autre",
}

function EscrowBadge({ status }: { status: string }) {
  const variant = status === "HELD" ? "default" : status === "REFUNDED" ? "destructive" : "outline"
  return <Badge variant={variant}>{ESCROW[status] ?? status}</Badge>
}

const TABS = [
  { key: "envois", label: "Envois", url: "/livraison/" },
  { key: "sequestres", label: "Séquestres", url: "/livraison/sequestres/" },
  { key: "versements", label: "Versements", url: "/livraison/versements/" },
  { key: "incidents", label: "Incidents", url: "/livraison/incidents/" },
]

export function LivraisonView({ tab }: { tab: "envois" | "sequestres" | "versements" | "incidents" }) {
  const { can } = useAuth()
  const summary = useApi<Summary>("/admin/livraison/summary")
  const [shipmentId, setShipmentId] = React.useState<number | null>(null)
  const s = summary.data
  return (
    <ConsoleShell title="Honam Livraison" permission="livraison.view">
      <div className="flex flex-wrap items-center gap-2 text-sm">
        {s && (s.module_enabled
          ? <Badge>Module ouvert</Badge>
          : <Badge variant="outline">Module fermé : invisible dans l&apos;application</Badge>)}
        <span className="text-muted-foreground">
          S&apos;ouvre dans <Link className="underline" href="/modules/">Modules</Link> et pays par pays
          dans <Link className="underline" href="/countries/">Pays</Link>.
        </span>
      </div>
      <nav className="flex flex-wrap gap-2">
        {TABS.map((t) => (
          <Button key={t.key} asChild size="sm" variant={t.key === tab ? "default" : "outline"}>
            <Link href={t.url}>{t.label}</Link>
          </Button>
        ))}
      </nav>
      {s && (
        <div className="grid grid-cols-2 gap-3 @3xl/main:grid-cols-4">
          <Stat title="Argent retenu" value={fcfa(s.escrow.HELD?.amount ?? 0)} hint={`${s.escrow.HELD?.count ?? 0} envois`} />
          <Stat title="Versements à faire" value={fcfa(Object.values(s.payouts_due).reduce((a, b) => a + b.amount, 0))}
            hint={`${Object.values(s.payouts_due).reduce((a, b) => a + b.count, 0)} versements`} />
          <Stat title="Livrés" value={String(s.shipments.DELIVERED ?? 0)}
            hint={`Frais ${fcfa(s.service_fees)} · commissions ${fcfa(s.commissions)}`} />
          <Stat title="Incidents ouverts" value={String(s.incidents_open)}
            hint={`Refus au retrait ${s.refused_at_pickup} · absents ${s.returned_absent}`} />
        </div>
      )}
      {tab === "envois" && <ShipmentsTab onOpen={setShipmentId} />}
      {tab === "sequestres" && <EscrowTab onOpen={setShipmentId} />}
      {tab === "versements" && <PayoutsTab canPay={can("livraison.payouts")} onChanged={summary.reload} onOpen={setShipmentId} />}
      {tab === "incidents" && <IncidentsTab canManage={can("livraison.manage")} onChanged={summary.reload} onOpen={setShipmentId} />}
      <ShipmentSheet id={shipmentId} onClose={() => setShipmentId(null)} onChanged={summary.reload}
        canManage={can("livraison.manage")} canPay={can("livraison.payouts")} />
    </ConsoleShell>
  )
}

function Stat({ title, value, hint }: { title: string; value: string; hint?: string }) {
  return (
    <Card>
      <CardHeader>
        <CardDescription>{title}</CardDescription>
        <CardTitle className="text-xl tabular-nums">{value}</CardTitle>
        {hint && <CardDescription className="text-xs">{hint}</CardDescription>}
      </CardHeader>
    </Card>
  )
}

function ShipmentsTab({ onOpen }: { onOpen: (id: number) => void }) {
  const list = useApi<{ items: Shipment[] }>("/admin/livraison/shipments")
  return (
    <SimpleTable rows={list.data?.items ?? null} onRowClick={(r) => onOpen(r.id)} empty="Aucun envoi." illustration="search_empty"
      columns={[
        { header: "N°", cell: (r) => `#${r.id}`, sortValue: (r) => r.id },
        { header: "Type", cell: (r) => KIND[r.kind] ?? r.kind },
        { header: "Pays", cell: (r) => r.country },
        { header: "Expéditeur", cell: (r) => r.sender ?? "—" },
        { header: "Destinataire", cell: (r) => r.recipient ?? "—" },
        { header: "Coursier", cell: (r) => r.courier ?? "—" },
        { header: "Total", cell: (r) => <span className="tabular-nums">{fcfa(r.total)}</span>, sortValue: (r) => r.total },
        { header: "Étape", cell: (r) => <Badge variant="outline">{STATUS[r.status] ?? r.status}</Badge> },
        { header: "Séquestre", cell: (r) => <EscrowBadge status={r.escrow_status} /> },
        { header: "Créé le", cell: (r) => when(r.created_at), sortValue: (r) => r.created_at },
      ]} />
  )
}

function EscrowTab({ onOpen }: { onOpen: (id: number) => void }) {
  const list = useApi<{ items: Shipment[] }>("/admin/livraison/shipments")
  const rows = (list.data?.items ?? null)?.filter((r) => r.escrow_status !== "NONE") ?? null
  return (
    <SimpleTable rows={rows} onRowClick={(r) => onOpen(r.id)} empty="Aucun séquestre." illustration="search_empty"
      columns={[
        { header: "N°", cell: (r) => `#${r.id}`, sortValue: (r) => r.id },
        { header: "Séquestre", cell: (r) => <EscrowBadge status={r.escrow_status} /> },
        { header: "Retenu", cell: (r) => <span className="tabular-nums">{fcfa(r.held_amount)}</span>, sortValue: (r) => r.held_amount },
        { header: "Coursier", cell: (r) => r.courier_due ? fcfa(r.courier_due) : "—" },
        { header: "Vendeur", cell: (r) => r.seller_due ? fcfa(r.seller_due) : "—" },
        { header: "Commission", cell: (r) => r.commission ? fcfa(r.commission) : "—" },
        { header: "Remboursé", cell: (r) => r.refund_due ? fcfa(r.refund_due) : "—" },
        { header: "Dette boutique", cell: (r) => r.seller_debt ? <Badge variant="destructive">{fcfa(r.seller_debt)}</Badge> : "—" },
        { header: "Payé le", cell: (r) => when(r.paid_at) },
        { header: "Réglé le", cell: (r) => when(r.settled_at) },
      ]} />
  )
}

function PayoutsTab({ canPay, onChanged, onOpen }: { canPay: boolean; onChanged: () => void; onOpen: (id: number) => void }) {
  const [status, setStatus] = React.useState<"DUE" | "SENT">("DUE")
  const list = useApi<{ items: Payout[] }>(`/admin/livraison/payouts?status=${status}`)
  const [paying, setPaying] = React.useState<Payout | null>(null)
  return (
    <>
      <p className="text-sm text-muted-foreground">
        Chaque versement se déclenche chez le prestataire de paiement [à préciser], vers le compte Mobile Money indiqué ;
        on le marque ensuite « versé » avec la référence du virement. Rien ne part tout seul.
      </p>
      <SimpleTable rows={list.data?.items ?? null} empty={status === "DUE" ? "Aucun versement à faire." : "Aucun versement fait."}
        illustration="search_empty"
        toolbar={
          <div className="flex gap-2">
            <Button size="sm" variant={status === "DUE" ? "default" : "outline"} onClick={() => setStatus("DUE")}>À faire</Button>
            <Button size="sm" variant={status === "SENT" ? "default" : "outline"} onClick={() => setStatus("SENT")}>Faits</Button>
          </div>
        }
        columns={[
          { header: "Envoi", cell: (p) => <button className="underline" onClick={() => onOpen(p.shipment_id)}>#{p.shipment_id}</button> },
          { header: "Pour", cell: (p) => ROLE[p.role] ?? p.role },
          { header: "Bénéficiaire", cell: (p) => p.beneficiary ?? "—" },
          { header: "Compte Mobile Money", cell: (p) => p.wallet_phone ?? "—" },
          { header: "Montant", cell: (p) => <span className="tabular-nums">{fcfa(p.amount)}</span>, sortValue: (p) => p.amount },
          { header: "Dû depuis", cell: (p) => when(p.created_at), sortValue: (p) => p.created_at },
          { header: "Référence", cell: (p) => p.reference ? `${p.reference} · ${when(p.sent_at)} · ${p.sent_by ?? ""}` : "—" },
          { header: "", cell: (p) => p.status === "DUE" && canPay
            ? <Button size="sm" onClick={() => setPaying(p)}>Marquer versé</Button> : null },
        ]} />
      <SentDialog payout={paying} onClose={() => setPaying(null)} onDone={() => { list.reload(); onChanged() }} />
    </>
  )
}

function SentDialog({ payout, onClose, onDone }: { payout: Payout | null; onClose: () => void; onDone: () => void }) {
  const [reference, setReference] = React.useState("")
  const [busy, setBusy] = React.useState(false)
  React.useEffect(() => { if (payout) setReference("") }, [payout])
  return (
    <Dialog open={payout !== null} onOpenChange={(o) => { if (!o) onClose() }}>
      <DialogContent>
        <DialogHeader>
          <DialogTitle>Versement fait ?</DialogTitle>
          <DialogDescription>
            {payout && `${ROLE[payout.role] ?? payout.role} · ${fcfa(payout.amount)} vers ${payout.wallet_phone ?? "—"}. `}
            Indique la référence du virement chez le prestataire : elle part au journal d&apos;audit.
          </DialogDescription>
        </DialogHeader>
        <Label htmlFor="ref">Référence</Label>
        <Input id="ref" value={reference} maxLength={80} onChange={(e) => setReference(e.target.value)} />
        <DialogFooter>
          <Button variant="outline" onClick={onClose}>Annuler</Button>
          <Button disabled={busy || reference.trim().length < 3} onClick={async () => {
            if (!payout) return
            setBusy(true)
            try {
              await act(`/admin/livraison/payouts/${payout.id}/sent`, { body: { reference: reference.trim() } }, "Versement tracé")
              onDone(); onClose()
            } catch { /* déjà signalé */ } finally { setBusy(false) }
          }}>Marquer versé</Button>
        </DialogFooter>
      </DialogContent>
    </Dialog>
  )
}

function IncidentsTab({ canManage, onChanged, onOpen }: { canManage: boolean; onChanged: () => void; onOpen: (id: number) => void }) {
  const [status, setStatus] = React.useState<"OPEN" | "RESOLVED">("OPEN")
  const list = useApi<{ items: Incident[] }>(`/admin/livraison/incidents?status=${status}`)
  const [resolving, setResolving] = React.useState<Incident | null>(null)
  return (
    <>
      <SimpleTable rows={list.data?.items ?? null} empty="Aucun incident." illustration="search_empty"
        toolbar={
          <div className="flex gap-2">
            <Button size="sm" variant={status === "OPEN" ? "default" : "outline"} onClick={() => setStatus("OPEN")}>Ouverts</Button>
            <Button size="sm" variant={status === "RESOLVED" ? "default" : "outline"} onClick={() => setStatus("RESOLVED")}>Traités</Button>
          </div>
        }
        columns={[
          { header: "Envoi", cell: (i) => <button className="underline" onClick={() => onOpen(i.shipment_id)}>#{i.shipment_id}</button> },
          { header: "Problème", cell: (i) => INCIDENT[i.kind] ?? i.kind },
          { header: "Signalé par", cell: (i) => `${i.reporter ?? "—"} (${i.reporter_role.toLowerCase()})` },
          { header: "Note", cell: (i) => i.note ?? "—" },
          { header: "Le", cell: (i) => when(i.created_at), sortValue: (i) => i.created_at },
          { header: "Décision", cell: (i) => i.resolution
            ? <span>{i.resolution}{i.counted_as_default && <Badge variant="destructive" className="ml-1">Défaut</Badge>}</span> : "—" },
          { header: "", cell: (i) => i.status === "OPEN" && canManage
            ? <Button size="sm" onClick={() => setResolving(i)}>Traiter</Button> : null },
        ]} />
      <ResolveDialog incident={resolving} onClose={() => setResolving(null)} onDone={() => { list.reload(); onChanged() }} />
    </>
  )
}

function ResolveDialog({ incident, onClose, onDone }: { incident: Incident | null; onClose: () => void; onDone: () => void }) {
  const [resolution, setResolution] = React.useState("")
  const [countDefault, setCountDefault] = React.useState(false)
  const [busy, setBusy] = React.useState(false)
  React.useEffect(() => { if (incident) { setResolution(""); setCountDefault(false) } }, [incident])
  return (
    <Dialog open={incident !== null} onOpenChange={(o) => { if (!o) onClose() }}>
      <DialogContent>
        <DialogHeader>
          <DialogTitle>Traiter l&apos;incident</DialogTitle>
          <DialogDescription>
            Un défaut compte avec ceux d&apos;Honam Pharmacie : au troisième, le compte coursier est suspendu
            (il peut contester sous 48 h). Un refus motivé au retrait n&apos;est jamais un défaut.
          </DialogDescription>
        </DialogHeader>
        <Textarea placeholder="Décision (obligatoire)" value={resolution} maxLength={500}
          onChange={(e) => setResolution(e.target.value)} />
        <label className="flex items-center gap-2 text-sm">
          <Checkbox checked={countDefault} onCheckedChange={(v) => setCountDefault(v === true)} />
          Compter un défaut de livraison au coursier
        </label>
        <DialogFooter>
          <Button variant="outline" onClick={onClose}>Annuler</Button>
          <Button disabled={busy || resolution.trim().length < 3} variant={countDefault ? "destructive" : "default"}
            onClick={async () => {
              if (!incident) return
              setBusy(true)
              try {
                await act(`/admin/livraison/incidents/${incident.id}/resolve`,
                  { body: { resolution: resolution.trim(), count_default: countDefault } }, "Incident traité")
                onDone(); onClose()
              } catch { /* déjà signalé */ } finally { setBusy(false) }
            }}>Enregistrer</Button>
        </DialogFooter>
      </DialogContent>
    </Dialog>
  )
}

function ShipmentSheet({ id, onClose, onChanged, canManage, canPay }: {
  id: number | null; onClose: () => void; onChanged: () => void; canManage: boolean; canPay: boolean
}) {
  const detail = useApi<Detail>(id ? `/admin/livraison/shipments/${id}` : null)
  const [refunding, setRefunding] = React.useState(false)
  const [debt, setDebt] = React.useState(false)
  const d = id ? detail.data : null
  const closed = d ? ["DELIVERED", "CANCELLED", "REFUSED_PICKUP", "REFUSED_DELIVERY", "RETURNED"].includes(d.status) : true
  return (
    <Sheet open={id !== null} onOpenChange={(o) => { if (!o) onClose() }}>
      <SheetContent className="w-full overflow-y-auto sm:max-w-xl">
        <SheetHeader>
          <SheetTitle>Envoi #{id}</SheetTitle>
          <SheetDescription>{d ? `${KIND[d.kind] ?? d.kind} · ${STATUS[d.status] ?? d.status}` : "Chargement…"}</SheetDescription>
        </SheetHeader>
        {d && (
          <div className="flex flex-col gap-4 px-4 pb-6">
            <Fields rows={[
              ["Expéditeur", d.sender ?? "—"], ["Destinataire", d.recipient ?? "—"],
              ["Vendeur", d.seller ?? "—"], ["Coursier", d.courier ?? "—"],
              ["Retrait", d.pickup_address], ["Livraison", d.dropoff_address ?? "—"],
              ["Colis", `${d.size} · ${d.content}`],
              ["Distance", d.distance_km != null ? `${d.distance_km} km · ${d.credits} crédit(s)` : "—"],
              ["Article", d.item_price ? fcfa(d.item_price) : "—"],
              ["Course", fcfa(d.course_price + d.large_fee)], ["Frais de service", fcfa(d.service_fee)],
              ["Total", fcfa(d.total)], ["Séquestre", <EscrowBadge key="e" status={d.escrow_status} />],
              ["Retenu", fcfa(d.held_amount)],
              ["Refus", d.refusal_reason ? `${d.refusal_reason}${d.refusal_note ? ` · ${d.refusal_note}` : ""}` : "—"],
              ["Note de la course", d.rating ? `${d.rating}/5` : "—"],
              ["Annulation", d.cancel_reason ?? "—"],
            ]} />
            <div className="flex flex-wrap gap-2">
              {canManage && !closed && <Button variant="destructive" size="sm" onClick={() => setRefunding(true)}>Annuler et rembourser</Button>}
              {canPay && d.seller_debt > 0 && <Button size="sm" variant="outline" onClick={() => setDebt(true)}>
                Dette de la boutique reprise ({fcfa(d.seller_debt)})</Button>}
            </div>
            <Section title="Versements">
              {d.payouts.length === 0 ? <p className="text-sm text-muted-foreground">Aucun versement dû.</p> : (
                <ul className="text-sm">{d.payouts.map((p) => (
                  <li key={p.id}>{ROLE[p.role] ?? p.role} · {fcfa(p.amount)} · {p.wallet_phone ?? "—"} ·{" "}
                    {p.status === "SENT" ? `versé (${p.reference})` : "à faire"}</li>
                ))}</ul>
              )}
            </Section>
            <Section title="Suivi">
              <ul className="text-sm">{d.events.map((e, n) => (
                <li key={n}><span className="text-muted-foreground">{when(e.at)}</span> · {STATUS[e.status] ?? e.status}
                  {e.note ? ` — ${e.note}` : ""}{e.actor ? ` (${e.actor})` : ""}</li>
              ))}</ul>
            </Section>
            {d.incidents.length > 0 && (
              <Section title="Incidents">
                <ul className="text-sm">{d.incidents.map((i) => (
                  <li key={i.id}>{INCIDENT[i.kind] ?? i.kind} · {i.status === "OPEN" ? "ouvert" : i.resolution}</li>
                ))}</ul>
              </Section>
            )}
          </div>
        )}
        <ReasonDialog open={refunding} onOpenChange={setRefunding} title="Annuler et rembourser ?"
          description="L'argent retenu devient un remboursement dû au payeur, à déclencher dans « Versements »."
          confirm="Rembourser" destructive
          onConfirm={async (reason) => {
            await act(`/admin/livraison/shipments/${id}/refund`, { body: { reason } }, "Envoi remboursé")
            detail.reload(); onChanged()
          }} />
        <ReasonDialog open={debt} onOpenChange={setDebt} title="Dette de la boutique reprise ?"
          description="La course d'un article non conforme est à la charge de la boutique : un remboursement de ce montant devient dû à l'acheteuse."
          confirm="Confirmer"
          onConfirm={async (reason) => {
            await act(`/admin/livraison/shipments/${id}/seller-debt/settled`, { body: { reason } }, "Dette reprise")
            detail.reload(); onChanged()
          }} />
      </SheetContent>
    </Sheet>
  )
}
