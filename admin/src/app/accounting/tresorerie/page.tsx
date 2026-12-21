"use client"

import * as React from "react"
import { IconBuildingBank, IconCash, IconPlus } from "@tabler/icons-react"

import { AccPage, Btn, ErrorNote, Field, NativeSelect, Num, P, StatusPill, Tier, call, useMeta, xof } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { StatWidget } from "@/components/widgets"
import { Button } from "@/components/ui/button"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { useApi, useAuth } from "@/lib/auth"

type TA = { id: number; kind: string; label: string; account: string; bank_name: string | null; iban: string | null; balance: number }
type Pay = { id: number; kind: string; status: string; date: string; amount: number; tier: string | null; treasury: string; to_treasury: string | null; reference: string | null; invoice_id: number | null; created_by_id: number; created_by: string | null }
const KINDS: Record<string, string> = { RECEIPT: "Encaissement", DISBURSEMENT: "Décaissement", TRANSFER: "Virement interne", ADVANCE_IN: "Acompte reçu", ADVANCE_OUT: "Acompte versé" }
const today = () => new Date().toISOString().slice(0, 10)

export default function TreasuryPage() {
  const { can, me } = useAuth()
  const meta = useMeta()
  const tr = useApi<{ items: TA[]; total: number }>(`${P}/treasury`)
  const [page, setPage] = React.useState(1)
  const pays = useApi<{ items: Pay[]; total: number }>(`${P}/payments?page=${page}&size=20`)
  const tiers = useApi<{ items: Tier[] }>(`${P}/tiers`)
  const [acct, setAcct] = React.useState(false)
  const [op, setOp] = React.useState(false)
  const [a, setA] = React.useState({ kind: "BANK", label: "", bank_name: "", iban: "" })
  const [o, setO] = React.useState({ kind: "RECEIPT", treasury: "", to: "", tier: "", amount: "", date: today(), ref: "" })
  const refresh = () => { tr.reload(); pays.reload(); meta.reload() }
  const needTier = o.kind !== "TRANSFER"
  const tierList = tiers.data?.items.filter((t) => (o.kind === "RECEIPT" || o.kind === "ADVANCE_IN") ? t.kind === "CLIENT" || t.kind === "PARTENAIRE" || t.kind === "SALARIE" : true) ?? []
  return (
    <AccPage title="Trésorerie et caisses" actions={<>
      {can("accounting.settings") && <Btn variant="outline" onClick={() => setAcct(true)}><IconPlus className="size-4" />Compte de banque ou caisse</Btn>}
      {can("accounting.entry") && <Btn onClick={() => setOp(true)}><IconPlus className="size-4" />Opération</Btn>}</>}>
      <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
        <StatWidget label="Trésorerie totale" value={`${xof(tr.data?.total)} FCFA`} icon={IconCash} tone="info" hint="Écritures validées" />
        {tr.data?.items.map((t) => <StatWidget key={t.id} label={`${t.label} (${t.account})`} value={`${xof(t.balance)} FCFA`} icon={IconBuildingBank} tone={t.balance < 0 ? "danger" : "primary"} hint={t.kind === "BANK" ? t.bank_name ?? "Banque" : "Caisse"} />)}
      </div>
      <ErrorNote error={tr.error ?? pays.error} />
      <Tabs defaultValue="ops">
        <TabsList><TabsTrigger value="ops">Opérations</TabsTrigger></TabsList>
        <TabsContent value="ops">
          <p className="mb-2 text-sm text-muted-foreground">Une opération est saisie en brouillon puis validée par une autre personne : l&apos;écriture est alors générée et la facture lettrée. Les virements internes passent par le compte 585.</p>
          <SimpleTable<Pay> rows={pays.data?.items ?? null} page={page} total={pays.data?.total} size={20} onPage={setPage} empty="Aucune opération." columns={[
            { header: "Date", cell: (p) => p.date }, { header: "Type", cell: (p) => KINDS[p.kind] },
            { header: "Compte", cell: (p) => p.to_treasury ? `${p.treasury} → ${p.to_treasury}` : p.treasury }, { header: "Tiers", cell: (p) => p.tier ?? "—" },
            { header: "Montant", className: "text-right", cell: (p) => <Num className="font-medium">{xof(p.amount)}</Num> },
            { header: "Statut", cell: (p) => <StatusPill status={p.status} /> },
            { header: "", cell: (p) => p.status === "DRAFT" ? (
              <div className="flex gap-1">
                {can("accounting.validate") && (p.created_by_id === me?.id && me?.role !== "SUPER_ADMIN"
                  ? <span className="text-xs text-muted-foreground">À valider par un autre</span>
                  : <Button size="sm" onClick={async () => { try { await call(`/payments/${p.id}/validate`, "POST", undefined, "Opération validée, écriture générée"); refresh() } catch { /* toast */ } }}>Valider</Button>)}
                {can("accounting.entry") && <Button size="sm" variant="ghost" onClick={async () => { try { await call(`/payments/${p.id}`, "DELETE", undefined, "Brouillon supprimé"); refresh() } catch { /* toast */ } }}>Supprimer</Button>}
              </div>) : null },
          ]} />
        </TabsContent>
      </Tabs>

      <Dialog open={acct} onOpenChange={setAcct}>
        <DialogContent>
          <DialogHeader><DialogTitle>Nouveau compte de trésorerie</DialogTitle><DialogDescription>Un sous-compte du 521 (banque) ou du 571 (caisse) est créé et rattaché au journal BQ ou CA.</DialogDescription></DialogHeader>
          <Field label="Type"><NativeSelect value={a.kind} onChange={(v) => setA({ ...a, kind: v })}><option value="BANK">Banque</option><option value="CASH">Caisse</option></NativeSelect></Field>
          <Field label="Libellé"><Input className="h-9" value={a.label} onChange={(e) => setA({ ...a, label: e.target.value })} /></Field>
          {a.kind === "BANK" && <div className="grid grid-cols-2 gap-3"><Field label="Banque"><Input className="h-9" value={a.bank_name} onChange={(e) => setA({ ...a, bank_name: e.target.value })} /></Field>
            <Field label="IBAN / RIB"><Input className="h-9" value={a.iban} onChange={(e) => setA({ ...a, iban: e.target.value })} /></Field></div>}
          <DialogFooter><Button variant="outline" onClick={() => setAcct(false)}>Annuler</Button>
            <Button disabled={a.label.trim().length < 2} onClick={async () => { try { await call("/treasury", "POST", { kind: a.kind, label: a.label, bank_name: a.bank_name || null, iban: a.iban || null }, "Compte créé"); setAcct(false); setA({ ...a, label: "" }); refresh() } catch { /* toast */ } }}>Créer</Button></DialogFooter>
        </DialogContent>
      </Dialog>

      <Dialog open={op} onOpenChange={setOp}>
        <DialogContent>
          <DialogHeader><DialogTitle>Nouvelle opération de trésorerie</DialogTitle><DialogDescription>Pour régler une facture précise, ouvre-la dans Ventes ou Achats et utilise « Encaisser » ou « Régler ».</DialogDescription></DialogHeader>
          <Field label="Type"><NativeSelect value={o.kind} onChange={(v) => setO({ ...o, kind: v })}>{Object.entries(KINDS).map(([k, v]) => <option key={k} value={k}>{v}</option>)}</NativeSelect></Field>
          <Field label={o.kind === "TRANSFER" ? "Compte débité" : "Banque ou caisse"}><NativeSelect value={o.treasury} onChange={(v) => setO({ ...o, treasury: v })}><option value="">Choisir…</option>{meta.data?.treasury.map((t) => <option key={t.id} value={t.id}>{t.label} ({t.account})</option>)}</NativeSelect></Field>
          {o.kind === "TRANSFER" && <Field label="Compte crédité"><NativeSelect value={o.to} onChange={(v) => setO({ ...o, to: v })}><option value="">Choisir…</option>{meta.data?.treasury.filter((t) => String(t.id) !== o.treasury).map((t) => <option key={t.id} value={t.id}>{t.label} ({t.account})</option>)}</NativeSelect></Field>}
          {needTier && <Field label="Tiers"><NativeSelect value={o.tier} onChange={(v) => setO({ ...o, tier: v })}><option value="">Choisir…</option>{tierList.map((t) => <option key={t.id} value={t.id}>{t.code} — {t.name}</option>)}</NativeSelect></Field>}
          <div className="grid grid-cols-2 gap-3">
            <Field label="Montant (FCFA)"><Input className="h-9" inputMode="numeric" value={o.amount} onChange={(e) => setO({ ...o, amount: e.target.value.replace(/\D/g, "") })} /></Field>
            <Field label="Date"><Input type="date" className="h-9" value={o.date} onChange={(e) => setO({ ...o, date: e.target.value })} /></Field>
          </div>
          <Field label="Référence"><Input className="h-9" value={o.ref} onChange={(e) => setO({ ...o, ref: e.target.value })} /></Field>
          <DialogFooter><Button variant="outline" onClick={() => setOp(false)}>Annuler</Button>
            <Button disabled={!o.treasury || !o.amount || (needTier && !o.tier) || (o.kind === "TRANSFER" && !o.to)} onClick={async () => {
              try {
                await call("/payments", "POST", { kind: o.kind, payment_date: o.date, amount: Number(o.amount), treasury_account_id: Number(o.treasury), to_treasury_account_id: o.to ? Number(o.to) : null, tier_id: o.tier ? Number(o.tier) : null, reference: o.ref || null }, "Opération saisie : à valider")
                setOp(false); refresh()
              } catch { /* toast */ }
            }}>Enregistrer</Button></DialogFooter>
        </DialogContent>
      </Dialog>
    </AccPage>
  )
}
