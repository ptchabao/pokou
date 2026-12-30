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
  module_enabled: boolean; stores: number; orders_active: number; orders_delivered: number
  escrow_held: number; refunds_pending: number; store_payouts_due: number; courier_payouts_due: number
  service_fee: number; store_fee: number
}
type Store = {
  id: number; name: string; city: string; area: string | null; country: string; status: string
  owner_name: string | null; owner_phone: string | null; payout_account: string | null
  opened_at: string; opened_by: string | null; free_until: string; orders: number; response_minutes: number | null
}
type Order = {
  id: number; reference: string; status: string; store: { name: string } | null; client_name: string | null
  recipient_name: string | null; delivery_address: string; groceries_total: number | null; delivery_price: number | null
  heavy_supplement: number | null; service_fee: number | null; total: number | null; weight_kg: number | null
  escrow: string; courier_name: string | null; created_at: string; delivered_at: string | null; failure_reason: string | null
}
type DueDay = {
  store_id: number; store: string; payout_account: string | null; day: string; orders_count: number
  sales_total: number; pokou_fees: number; payment_fees: number; net: number
}
type PaidDay = { id: number; store: string | null; day: string; orders_count: number; sales_total: number; pokou_fees: number; payment_fees: number; net: number; reference: string | null; paid_at: string; paid_by: string | null }
type CourierDue = { order_id: number; reference: string; courier: string | null; wallet_phone: string | null; amount: number; delivered_at: string | null }

const STATUS: Record<string, string> = {
  SENT: "Liste envoyée", ANSWERED: "Réponse du magasin", PAID: "Payée", READY: "Prête", IN_DELIVERY: "En route",
  DELIVERED: "Livrée", EXPIRED: "Réponse expirée", DECLINED: "Refusée par le client", CANCELLED: "Annulée", FAILED: "Livraison ratée",
}

export default function GroceryPage() {
  const { can } = useAuth()
  const manage = can("grocery.manage")
  const overview = useApi<Overview>("/admin/grocery/overview")
  const stores = useApi<{ items: Store[] }>("/admin/grocery/stores")
  const orders = useApi<{ items: Order[] }>("/admin/grocery/orders")
  const due = useApi<{ items: DueDay[] }>("/admin/grocery/payouts/due")
  const paid = useApi<{ items: PaidDay[] }>("/admin/grocery/payouts")
  const couriers = useApi<{ items: CourierDue[] }>("/admin/grocery/courier-payouts")
  const refunds = useApi<{ items: Order[] }>("/admin/grocery/refunds")
  const reloadAll = () => [overview, stores, orders, due, paid, couriers, refunds].forEach((r) => r.reload())
  const o = overview.data

  return (
    <ConsoleShell title="Grocery — courses livrées" permission="grocery.view">
      <p className="text-sm text-muted-foreground">
        Courses commandées par message et livrées par Win Pokou (lot 3, cahier 15, CGV F3 et D5). Le client paie courses,
        course et 200 FCFA de frais de service ; l&apos;argent reste au séquestre : la course est due au coursier au code du
        destinataire, les courses sont versées au magasin chaque soir (2 mois offerts, puis 200 FCFA par livraison, frais
        de paiement retenus).
      </p>
      {o && !o.module_enabled && (
        <Card className="border-amber-300 bg-amber-50 dark:bg-amber-950/30">
          <CardContent className="text-sm">
            Le service est <b>fermé</b> : il n&apos;apparaît dans aucune appli. Pour l&apos;ouvrir, activez le module
            « grocery » dans <Link className="underline" href="/modules/">Modules</Link>, puis cochez Grocery pour chaque
            pays dans <Link className="underline" href="/countries/">Pays</Link>.
          </CardContent>
        </Card>
      )}
      {o && (
        <div className="grid grid-cols-2 gap-3 md:grid-cols-4">
          <Stat label="Magasins" value={o.stores} />
          <Stat label="Commandes en cours" value={o.orders_active} hint={`${o.orders_delivered} livrées`} />
          <Stat label="Au séquestre" value={fcfa(o.escrow_held)} />
          <Stat label="À rembourser" value={fcfa(o.refunds_pending)} />
          <Stat label="Versements du soir dus" value={o.store_payouts_due} />
          <Stat label="Courses à verser" value={o.courier_payouts_due} />
        </div>
      )}
      <Tabs defaultValue="stores">
        <TabsList className="flex-wrap">
          <TabsTrigger value="stores">Magasins</TabsTrigger>
          <TabsTrigger value="orders">Commandes</TabsTrigger>
          <TabsTrigger value="payouts">Versements du soir</TabsTrigger>
          <TabsTrigger value="couriers">Courses des coursiers</TabsTrigger>
          <TabsTrigger value="refunds">Remboursements</TabsTrigger>
        </TabsList>

        <TabsContent value="stores" className="flex flex-col gap-4">
          {manage && <OpenStore onDone={reloadAll} />}
          <SimpleTable
            rows={stores.data?.items ?? null}
            empty="Aucun magasin partenaire."
            columns={[
              { header: "Magasin", cell: (r) => <div><div className="font-medium">{r.name}</div><div className="text-xs text-muted-foreground">{r.owner_name ?? "—"} · {r.owner_phone}</div></div>, sortValue: (r) => r.name },
              { header: "Lieu", cell: (r) => `${r.area ? r.area + ", " : ""}${r.city} (${r.country})` },
              { header: "Ouvert", cell: (r) => <div><div>{when(r.opened_at)}</div><div className="text-xs text-muted-foreground">par {r.opened_by ?? "—"}</div></div> },
              { header: "Offert jusqu'au", cell: (r) => when(r.free_until) },
              { header: "Commandes", cell: (r) => r.orders, sortValue: (r) => r.orders },
              { header: "Réponse", cell: (r) => r.response_minutes ? `${r.response_minutes} min` : "—" },
              { header: "Versement", cell: (r) => r.payout_account ?? "—" },
              { header: "Statut", cell: (r) => <Badge variant={r.status === "ACTIVE" ? "default" : "secondary"}>{r.status === "ACTIVE" ? "Actif" : r.status === "SUSPENDED" ? "Suspendu" : "Fermé"}</Badge> },
              ...(manage ? [{ header: "", cell: (r: Store) => (
                <Button size="sm" variant="outline" onClick={async () => {
                  try {
                    await api(`/admin/grocery/stores/${r.id}`, { method: "POST", body: { status: r.status === "ACTIVE" ? "SUSPENDED" : "ACTIVE" } })
                    stores.reload()
                  } catch (e) { toast.error((e as Error).message) }
                }}>{r.status === "ACTIVE" ? "Suspendre" : "Réactiver"}</Button>
              ) }] : []),
            ]}
          />
        </TabsContent>

        <TabsContent value="orders">
          <SimpleTable
            rows={orders.data?.items ?? null}
            empty="Aucune commande."
            columns={[
              { header: "Commande", cell: (r) => <div><div className="font-medium">{r.reference}</div><div className="text-xs text-muted-foreground">{r.store?.name}</div></div>, sortValue: (r) => r.id },
              { header: "Client → destinataire", cell: (r) => `${r.client_name ?? "—"} → ${r.recipient_name ?? "—"}` },
              { header: "Courses", cell: (r) => r.groceries_total == null ? "—" : `${fcfa(r.groceries_total)}${r.weight_kg ? ` · ${r.weight_kg} kg` : ""}` },
              { header: "Course + suppl.", cell: (r) => r.delivery_price == null ? "—" : fcfa((r.delivery_price ?? 0) + (r.heavy_supplement ?? 0)) },
              { header: "Total payé", cell: (r) => r.total == null ? "—" : fcfa(r.total) },
              { header: "Séquestre", cell: (r) => ESCROW_LABELS[r.escrow] ?? r.escrow },
              { header: "Coursier", cell: (r) => r.courier_name ?? "—" },
              { header: "Statut", cell: (r) => <Badge variant={r.status === "FAILED" || r.status === "CANCELLED" ? "destructive" : "secondary"}>{STATUS[r.status] ?? r.status}</Badge> },
              { header: "Créée", cell: (r) => when(r.created_at), sortValue: (r) => r.created_at },
              ...(manage ? [{ header: "", cell: (r: Order) => ["PAID", "READY", "IN_DELIVERY"].includes(r.status) ? (
                <TracedAction label="Ratée" field="reason" placeholder="Ce qui s'est passé" path={`/admin/grocery/orders/${r.id}/fail`} onDone={reloadAll} />
              ) : null }] : []),
            ]}
          />
        </TabsContent>

        <TabsContent value="payouts" className="flex flex-col gap-4">
          <Card>
            <CardHeader>
              <CardTitle>Versements du soir à faire</CardTitle>
              <CardDescription>Une ligne par magasin et par journée : les commandes livrées, nettes du forfait Pokou et des frais de paiement. Le magasin n&apos;a jamais rien à payer.</CardDescription>
            </CardHeader>
            <CardContent>
              <SimpleTable
                rows={due.data?.items ?? null}
                empty="Aucun versement à faire."
                searchable={false}
                columns={[
                  { header: "Magasin", cell: (r) => <div><div className="font-medium">{r.store}</div><div className="text-xs text-muted-foreground">{r.payout_account ?? "compte non renseigné"}</div></div> },
                  { header: "Journée", cell: (r) => r.day },
                  { header: "Commandes", cell: (r) => r.orders_count },
                  { header: "Ventes", cell: (r) => fcfa(r.sales_total) },
                  { header: "− forfait", cell: (r) => fcfa(r.pokou_fees) },
                  { header: "− frais", cell: (r) => fcfa(r.payment_fees) },
                  { header: "À verser", cell: (r) => <b>{fcfa(r.net)}</b> },
                  ...(manage ? [{ header: "", cell: (r: DueDay) => (
                    <TracedAction label="Verser" path="/admin/grocery/payouts" body={{ store_id: r.store_id, day: r.day }} onDone={reloadAll} />
                  ) }] : []),
                ]}
              />
            </CardContent>
          </Card>
          <SimpleTable
            rows={paid.data?.items ?? null}
            empty="Aucun versement fait."
            columns={[
              { header: "Magasin", cell: (r) => r.store ?? "—" },
              { header: "Journée", cell: (r) => r.day, sortValue: (r) => r.day },
              { header: "Versé", cell: (r) => <b>{fcfa(r.net)}</b> },
              { header: "Ventes / forfait / frais", cell: (r) => `${fcfa(r.sales_total)} / ${fcfa(r.pokou_fees)} / ${fcfa(r.payment_fees)}` },
              { header: "Référence", cell: (r) => r.reference ?? "—" },
              { header: "Le", cell: (r) => <div><div>{when(r.paid_at)}</div><div className="text-xs text-muted-foreground">par {r.paid_by ?? "—"}</div></div> },
            ]}
          />
        </TabsContent>

        <TabsContent value="couriers">
          <SimpleTable
            rows={couriers.data?.items ?? null}
            empty="Aucune course à verser."
            columns={[
              { header: "Commande", cell: (r) => r.reference },
              { header: "Coursier", cell: (r) => `${r.courier ?? "—"} · ${r.wallet_phone ?? ""}` },
              { header: "Course", cell: (r) => <b>{fcfa(r.amount)}</b> },
              { header: "Livrée", cell: (r) => when(r.delivered_at) },
              ...(manage ? [{ header: "", cell: (r: CourierDue) => <TracedAction label="Versée" path={`/admin/grocery/orders/${r.order_id}/courier-paid`} onDone={reloadAll} /> }] : []),
            ]}
          />
        </TabsContent>

        <TabsContent value="refunds">
          <SimpleTable
            rows={refunds.data?.items ?? null}
            empty="Aucun remboursement à faire."
            columns={[
              { header: "Commande", cell: (r) => `${r.reference} · ${r.store?.name ?? ""}` },
              { header: "Client", cell: (r) => r.client_name ?? "—" },
              { header: "Montant", cell: (r) => <b>{fcfa(r.total)}</b> },
              { header: "Motif", cell: (r) => r.failure_reason ?? STATUS[r.status] },
              ...(manage ? [{ header: "", cell: (r: Order) => <TracedAction label="Remboursé" path={`/admin/grocery/orders/${r.id}/refund`} onDone={reloadAll} /> }] : []),
            ]}
          />
        </TabsContent>
      </Tabs>
    </ConsoleShell>
  )
}

/** Le commercial ouvre l'espace magasin : les 2 mois offerts commencent. */
function OpenStore({ onDone }: { onDone: () => void }) {
  const empty = { phone: "", name: "", description: "", city: "", area: "", address: "", latitude: "", longitude: "", payout_account: "" }
  const [form, setForm] = React.useState(empty)
  const [busy, setBusy] = React.useState(false)
  const set = (k: keyof typeof empty) => (e: React.ChangeEvent<HTMLInputElement>) => setForm({ ...form, [k]: e.target.value })
  const submit = async () => {
    const latitude = Number(form.latitude.replace(",", "."))
    const longitude = Number(form.longitude.replace(",", "."))
    if (!Number.isFinite(latitude) || !Number.isFinite(longitude) || !form.latitude || !form.longitude) {
      toast.error("Indiquez la position du magasin (latitude et longitude).")
      return
    }
    setBusy(true)
    try {
      await api("/admin/grocery/stores", {
        method: "POST",
        body: { ...form, latitude, longitude, description: form.description || undefined, area: form.area || undefined, payout_account: form.payout_account || undefined },
      })
      toast.success("Espace magasin ouvert.")
      setForm(empty)
      onDone()
    } catch (e) {
      toast.error((e as Error).message)
    } finally {
      setBusy(false)
    }
  }
  const field = (k: keyof typeof empty, label: string, placeholder?: string) => (
    <div className="grid gap-1"><Label>{label}</Label><Input placeholder={placeholder} value={form[k]} onChange={set(k)} /></div>
  )
  return (
    <Card>
      <CardHeader>
        <CardTitle>Ouvrir un espace magasin</CardTitle>
        <CardDescription>Sur le compte Pokou du gérant. Grande enseigne ou petite épicerie : le magasin n&apos;a rien à payer.</CardDescription>
      </CardHeader>
      <CardContent className="grid gap-3 md:grid-cols-3">
        {field("phone", "Numéro du gérant", "+228…")}
        {field("name", "Nom du magasin")}
        {field("description", "Ce qu'il vend", "fruits, légumes, poisson")}
        {field("city", "Ville")}
        {field("area", "Quartier")}
        {field("address", "Adresse")}
        {field("latitude", "Latitude", "6.14")}
        {field("longitude", "Longitude", "1.21")}
        {field("payout_account", "Compte de versement", "Banque •• 2207")}
        <div className="flex items-end"><Button onClick={submit} disabled={busy || form.phone.length < 6 || form.name.length < 2}>Ouvrir</Button></div>
      </CardContent>
    </Card>
  )
}
