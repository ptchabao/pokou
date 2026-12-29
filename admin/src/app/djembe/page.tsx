"use client"

import * as React from "react"
import Link from "next/link"
import { toast } from "sonner"

import { ConsoleShell } from "@/components/console-shell"
import { ESCROW_LABELS, Stat, TracedAction } from "@/components/lot3-ui"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { api, fcfa, when } from "@/lib/api"
import { useApi, useAuth } from "@/lib/auth"

type Overview = {
  module_enabled: boolean; organizers: number; shows_on_sale: number; shows_cancelled: number
  tickets_sold: number; tickets_entered: number; escrow_held: number; refunds_pending: number
  charges_open: number; payouts_due: number; commission_rate: number
}
type Organizer = {
  id: number; name: string; city: string | null; country: string; status: string; opened_at: string
  first_year_until: string; amount_owed: number; can_open_box_office: boolean; payout_account: string | null
  user_name: string | null; user_phone: string | null; opened_by: string | null; shows: number
}
type Sales = { sold: number; capacity: number; gross: number; commission: number; payment_fees: number; net: number; entries: number; payout_due_at: string }
type Show = {
  id: number; title: string; city: string; venue: string; starts_at: string; status: string
  organizer: { name: string } | null; sales: Sales
}
type Payout = {
  show_id: number; title: string; organizer: string | null; payout_account: string | null; due_at: string
  orders: number; gross: number; commission: number; payment_fees: number; deductions: number; net: number
}
type PaidPayout = { id: number; show: string | null; organizer: string | null; gross: number; commission: number; payment_fees: number; deductions: number; net: number; reference: string | null; paid_at: string; paid_by: string | null }
type Refund = { id: number; amount: number; buyer: string | null; reason: string | null; refund_requested_at: string | null; show: { title: string } | null; escrow: string }
type Charge = { id: number; kind: string; amount: number; status: string; show: string | null; organizer: string | null; created_at: string; settled_at: string | null; note: string | null }

const SHOW_STATUS: Record<string, string> = {
  ON_SALE: "En vente", POSTPONED: "Reporté", CANCELLED: "Annulé (organisateur)",
  CANCELLED_AUTHORITIES: "Annulé (autorités)", ENDED: "Versé",
}
const CHARGE_STATUS: Record<string, string> = { OPEN: "Due", DEDUCTED: "Retirée d'un versement", SETTLED: "Réglée", WAIVED: "Abandonnée (autorités)" }

export default function DjembePage() {
  const { can } = useAuth()
  const manage = can("djembe.manage")
  const overview = useApi<Overview>("/admin/djembe/overview")
  const organizers = useApi<{ items: Organizer[] }>("/admin/djembe/organizers")
  const shows = useApi<{ items: Show[] }>("/admin/djembe/shows")
  const due = useApi<{ items: Payout[] }>("/admin/djembe/payouts/due")
  const paid = useApi<{ items: PaidPayout[] }>("/admin/djembe/payouts")
  const refunds = useApi<{ items: Refund[] }>("/admin/djembe/refunds")
  const charges = useApi<{ items: Charge[] }>("/admin/djembe/charges")
  const reloadAll = () => [overview, organizers, shows, due, paid, refunds, charges].forEach((r) => r.reload())
  const o = overview.data

  return (
    <ConsoleShell title="Djembé — billetterie" permission="djembe.view">
      <p className="text-sm text-muted-foreground">
        Billetterie de spectacles (lot 3, cahier 14, CGV F1 et F2). L&apos;argent des billets reste au séquestre jusqu&apos;au
        spectacle, puis est versé à l&apos;organisateur 48 h après, commission de 8 % et frais de paiement retenus. Les
        versements et les remboursements se déclenchent et se tracent ici.
      </p>
      {o && !o.module_enabled && (
        <Card className="border-amber-300 bg-amber-50 dark:bg-amber-950/30">
          <CardContent className="text-sm">
            Le service est <b>fermé</b> : il n&apos;apparaît dans aucune appli. Pour l&apos;ouvrir, activez le module
            « djembe » dans <Link className="underline" href="/modules/">Modules</Link>, puis cochez Djembé pour chaque pays
            dans <Link className="underline" href="/countries/">Pays</Link>.
          </CardContent>
        </Card>
      )}
      {o && (
        <div className="grid grid-cols-2 gap-3 md:grid-cols-4">
          <Stat label="Organisateurs" value={o.organizers} />
          <Stat label="Spectacles en vente" value={o.shows_on_sale} hint={`${o.shows_cancelled} annulés`} />
          <Stat label="Billets vendus" value={o.tickets_sold} hint={`${o.tickets_entered} entrées validées`} />
          <Stat label="Au séquestre" value={fcfa(o.escrow_held)} hint={`${o.payouts_due} versement(s) dû(s)`} />
          <Stat label="À rembourser" value={fcfa(o.refunds_pending)} />
          <Stat label="Sommes dues (annulations)" value={fcfa(o.charges_open)} />
        </div>
      )}
      <Tabs defaultValue="organizers">
        <TabsList className="flex-wrap">
          <TabsTrigger value="organizers">Organisateurs</TabsTrigger>
          <TabsTrigger value="shows">Spectacles</TabsTrigger>
          <TabsTrigger value="payouts">Versements</TabsTrigger>
          <TabsTrigger value="refunds">Remboursements</TabsTrigger>
          <TabsTrigger value="charges">Sommes dues</TabsTrigger>
        </TabsList>

        <TabsContent value="organizers" className="flex flex-col gap-4">
          {manage && <OpenOrganizer onDone={reloadAll} />}
          <SimpleTable
            rows={organizers.data?.items ?? null}
            empty="Aucun espace organisateur."
            columns={[
              { header: "Organisateur", cell: (r) => <div><div className="font-medium">{r.name}</div><div className="text-xs text-muted-foreground">{r.user_name ?? "—"} · {r.user_phone}</div></div>, sortValue: (r) => r.name },
              { header: "Ville", cell: (r) => `${r.city ?? "—"} (${r.country})` },
              { header: "Ouvert", cell: (r) => <div><div>{when(r.opened_at)}</div><div className="text-xs text-muted-foreground">par {r.opened_by ?? "—"}</div></div> },
              { header: "1re année jusqu'au", cell: (r) => when(r.first_year_until) },
              { header: "Spectacles", cell: (r) => r.shows },
              { header: "Dû", cell: (r) => r.amount_owed ? <Badge variant="destructive">{fcfa(r.amount_owed)}</Badge> : "—" },
              { header: "Statut", cell: (r) => <Badge variant={r.status === "ACTIVE" ? "default" : "secondary"}>{r.status === "ACTIVE" ? "Actif" : "Suspendu"}</Badge> },
              ...(manage ? [{ header: "", cell: (r: Organizer) => (
                <Button size="sm" variant="outline" onClick={async () => {
                  try {
                    await api(`/admin/djembe/organizers/${r.id}`, { method: "POST", body: { status: r.status === "ACTIVE" ? "SUSPENDED" : "ACTIVE" } })
                    organizers.reload()
                  } catch (e) { toast.error((e as Error).message) }
                }}>{r.status === "ACTIVE" ? "Suspendre" : "Réactiver"}</Button>
              ) }] : []),
            ]}
          />
        </TabsContent>

        <TabsContent value="shows">
          <SimpleTable
            rows={shows.data?.items ?? null}
            empty="Aucun spectacle."
            columns={[
              { header: "Spectacle", cell: (r) => <div><div className="font-medium">{r.title}</div><div className="text-xs text-muted-foreground">{r.venue}, {r.city} · {r.organizer?.name}</div></div>, sortValue: (r) => r.title },
              { header: "Date", cell: (r) => when(r.starts_at), sortValue: (r) => r.starts_at },
              { header: "Billets", cell: (r) => `${r.sales.sold} / ${r.sales.capacity}`, sortValue: (r) => r.sales.sold },
              { header: "Entrées", cell: (r) => r.sales.entries },
              { header: "Ventes", cell: (r) => fcfa(r.sales.gross), sortValue: (r) => r.sales.gross },
              { header: "Commission 8 %", cell: (r) => fcfa(r.sales.commission) },
              { header: "Frais", cell: (r) => fcfa(r.sales.payment_fees) },
              { header: "Statut", cell: (r) => <Badge variant={r.status.startsWith("CANCELLED") ? "destructive" : "secondary"}>{SHOW_STATUS[r.status] ?? r.status}</Badge> },
              ...(manage ? [{ header: "", cell: (r: Show) => r.status === "CANCELLED" ? (
                <TracedAction label="Autorités" field="note" placeholder="Motif (arrêté…)" path={`/admin/djembe/shows/${r.id}/authorities`} onDone={reloadAll} />
              ) : null }] : []),
            ]}
          />
        </TabsContent>

        <TabsContent value="payouts" className="flex flex-col gap-4">
          <Card>
            <CardHeader>
              <CardTitle>Versements dus</CardTitle>
              <CardDescription>48 h après la fin du spectacle. Les sommes dues après une annulation sont retirées si elles tiennent dans le versement.</CardDescription>
            </CardHeader>
            <CardContent>
              <SimpleTable
                rows={due.data?.items ?? null}
                empty="Aucun versement dû."
                searchable={false}
                columns={[
                  { header: "Spectacle", cell: (r) => <div><div className="font-medium">{r.title}</div><div className="text-xs text-muted-foreground">{r.organizer} · {r.payout_account ?? "compte non renseigné"}</div></div> },
                  { header: "Dû depuis", cell: (r) => when(r.due_at) },
                  { header: "Ventes", cell: (r) => fcfa(r.gross) },
                  { header: "− 8 %", cell: (r) => fcfa(r.commission) },
                  { header: "− frais", cell: (r) => fcfa(r.payment_fees) },
                  { header: "− dû", cell: (r) => fcfa(r.deductions) },
                  { header: "À verser", cell: (r) => <b>{fcfa(r.net)}</b> },
                  ...(manage ? [{ header: "", cell: (r: Payout) => <TracedAction label="Verser" path={`/admin/djembe/shows/${r.show_id}/payout`} onDone={reloadAll} /> }] : []),
                ]}
              />
            </CardContent>
          </Card>
          <SimpleTable
            rows={paid.data?.items ?? null}
            empty="Aucun versement fait."
            columns={[
              { header: "Spectacle", cell: (r) => `${r.show ?? "—"} · ${r.organizer ?? ""}` },
              { header: "Versé", cell: (r) => <b>{fcfa(r.net)}</b>, sortValue: (r) => r.net },
              { header: "Ventes / 8 % / frais / dû", cell: (r) => `${fcfa(r.gross)} / ${fcfa(r.commission)} / ${fcfa(r.payment_fees)} / ${fcfa(r.deductions)}` },
              { header: "Référence", cell: (r) => r.reference ?? "—" },
              { header: "Le", cell: (r) => <div><div>{when(r.paid_at)}</div><div className="text-xs text-muted-foreground">par {r.paid_by ?? "—"}</div></div>, sortValue: (r) => r.paid_at },
            ]}
          />
        </TabsContent>

        <TabsContent value="refunds">
          <SimpleTable
            rows={refunds.data?.items ?? null}
            empty="Aucun remboursement à faire."
            columns={[
              { header: "Commande", cell: (r) => `#${r.id} · ${r.show?.title ?? ""}` },
              { header: "Acheteur", cell: (r) => r.buyer ?? "—" },
              { header: "Montant", cell: (r) => <b>{fcfa(r.amount)}</b> },
              { header: "Motif", cell: (r) => r.reason ?? "—" },
              { header: "Demandé", cell: (r) => when(r.refund_requested_at) },
              { header: "Séquestre", cell: (r) => ESCROW_LABELS[r.escrow] ?? r.escrow },
              ...(manage ? [{ header: "", cell: (r: Refund) => <TracedAction label="Remboursé" path={`/admin/djembe/orders/${r.id}/refund`} onDone={reloadAll} /> }] : []),
            ]}
          />
        </TabsContent>

        <TabsContent value="charges">
          <SimpleTable
            rows={charges.data?.items ?? null}
            empty="Aucune somme due."
            columns={[
              { header: "Organisateur", cell: (r) => r.organizer ?? "—" },
              { header: "Spectacle", cell: (r) => r.show ?? "—" },
              { header: "Nature", cell: (r) => r.kind === "COMMISSION" ? "Commission 8 % (annulation)" : "Frais des remboursements" },
              { header: "Montant", cell: (r) => fcfa(r.amount) },
              { header: "Statut", cell: (r) => <Badge variant={r.status === "OPEN" ? "destructive" : "secondary"}>{CHARGE_STATUS[r.status] ?? r.status}</Badge> },
              { header: "Note", cell: (r) => r.note ?? "—" },
              ...(manage ? [{ header: "", cell: (r: Charge) => r.status === "OPEN" ? (
                <TracedAction label="Réglée" field="note" placeholder="Facture n°, règlement…" path={`/admin/djembe/charges/${r.id}/settle`} onDone={reloadAll} />
              ) : null }] : []),
            ]}
          />
        </TabsContent>
      </Tabs>
    </ConsoleShell>
  )
}

/** Le commercial ouvre l'espace organisateur d'un compte Pokou certifié Pro
 *  validé (jamais en libre inscription). */
function OpenOrganizer({ onDone }: { onDone: () => void }) {
  const [phone, setPhone] = React.useState("")
  const [name, setName] = React.useState("")
  const [city, setCity] = React.useState("")
  const [account, setAccount] = React.useState("")
  const [busy, setBusy] = React.useState(false)
  const submit = async () => {
    setBusy(true)
    try {
      await api("/admin/djembe/organizers", {
        method: "POST",
        body: { phone, name: name || undefined, city: city || undefined, payout_account: account || undefined },
      })
      toast.success("Espace organisateur ouvert.")
      setPhone(""); setName(""); setCity(""); setAccount("")
      onDone()
    } catch (e) {
      toast.error((e as Error).message)
    } finally {
      setBusy(false)
    }
  }
  return (
    <Card>
      <CardHeader>
        <CardTitle>Ouvrir un espace organisateur</CardTitle>
        <CardDescription>Le compte doit être Pokou certifié Pro (dossier validé). Le nom commercial du dossier est repris par défaut.</CardDescription>
      </CardHeader>
      <CardContent className="grid gap-3 md:grid-cols-5">
        <div className="grid gap-1"><Label>Numéro du compte</Label><Input placeholder="+228…" value={phone} onChange={(e) => setPhone(e.target.value)} /></div>
        <div className="grid gap-1"><Label>Nom affiché</Label><Input placeholder="(nom commercial)" value={name} onChange={(e) => setName(e.target.value)} /></div>
        <div className="grid gap-1"><Label>Ville</Label><Input value={city} onChange={(e) => setCity(e.target.value)} /></div>
        <div className="grid gap-1"><Label>Compte de versement</Label><Input placeholder="Banque •• 2207" value={account} onChange={(e) => setAccount(e.target.value)} /></div>
        <div className="flex items-end"><Button onClick={submit} disabled={busy || phone.length < 6}>Ouvrir</Button></div>
      </CardContent>
    </Card>
  )
}
