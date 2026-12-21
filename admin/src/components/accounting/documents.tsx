"use client"

import * as React from "react"
import { IconPlus, IconTrash } from "@tabler/icons-react"
import { toast } from "sonner"

import { AccPage, Account, AccountPicker, Btn, ErrorNote, Field, Meta, NativeSelect, Num, P, StatusPill, Tier, Toolbar, call, useAccounts, useMeta, xof } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { ReasonDialog } from "@/components/reason-dialog"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Sheet, SheetContent, SheetDescription, SheetHeader, SheetTitle } from "@/components/ui/sheet"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { useApi, useAuth } from "@/lib/auth"

type Doc = { id: number; kind: string; kind_label: string; number: string | null; reference: string | null; status: string; date: string; due_date: string | null
  tier_id: number; tier: string; total_ht: number; total_vat: number; total_ttc: number; paid: number; remaining: number | null; overdue: boolean; created_by_id: number; created_by: string | null; origin_id: number | null
  lines?: { id: number; label: string; quantity: string; unit_price: number; account: string; vat_rate: number; total_ht: number }[] }
type Paged = { items: Doc[]; total: number }
type FormLine = { label: string; quantity: string; unit_price: string; account_id: number | null; vat_rate: string }

const today = () => new Date().toISOString().slice(0, 10)
const KIND_NAMES: Record<string, string> = { QUOTE: "Devis", INVOICE: "Facture", CREDIT_NOTE: "Avoir", PURCHASE: "Facture fournisseur", PURCHASE_CREDIT: "Avoir fournisseur" }

export function DocumentsPage({ purchase }: { purchase: boolean }) {
  const { can, me } = useAuth()
  const meta = useMeta()
  const accounts = useAccounts()
  const tierKind = purchase ? "FOURNISSEUR" : "CLIENT"
  const tiers = useApi<{ items: Tier[] }>(`${P}/tiers?kind=${tierKind}`)
  const kinds = purchase ? ["PURCHASE", "PURCHASE_CREDIT"] : ["INVOICE", "CREDIT_NOTE", "QUOTE"]
  const [tab, setTab] = React.useState(kinds[0])
  const [page, setPage] = React.useState(1)
  const list = useApi<Paged>(`${P}/invoices?kinds=${tab}&page=${page}&size=20`)
  const [open, setOpen] = React.useState<number | null>(null)
  const detail = useApi<Doc>(open ? `${P}/invoices/${open}` : null)
  const [form, setForm] = React.useState<boolean>(false)
  const [cancel, setCancel] = React.useState(false)
  const [pay, setPay] = React.useState(false)
  const refresh = () => { list.reload(); detail.reload() }
  async function act(path: string, method: string, ok: string, body?: unknown) { try { return await call(path, method, body, ok).finally(refresh) } catch { return null } }
  const d = open ? detail.data : null
  const title = purchase ? "Achats et fournisseurs" : "Ventes et facturation"
  return (
    <AccPage title={title} actions={can("accounting.entry") ? <Btn onClick={() => setForm(true)}><IconPlus className="size-4" />{`Nouveau : ${KIND_NAMES[tab].toLowerCase()}`}</Btn> : undefined}>
      <p className="text-sm text-muted-foreground">
        {purchase ? "À la validation, l'écriture est générée : charges (6, 2 ou 3), TVA récupérable (4452, ou 4451 pour une immobilisation) à l'actif, fournisseur (401) au crédit."
          : "À la validation, l'écriture est générée : client (411) au débit, produits (7) et TVA collectée (4431) au crédit. Le règlement lettre la facture."}
        {" "}Celui qui a saisi un document ne peut pas le valider.
      </p>
      <Tabs value={tab} onValueChange={(v) => { setTab(v); setPage(1) }}>
        <TabsList>{kinds.map((k) => <TabsTrigger key={k} value={k}>{k === "QUOTE" ? "Devis" : k === "INVOICE" ? "Factures" : k === "CREDIT_NOTE" ? "Avoirs" : k === "PURCHASE" ? "Factures fournisseurs" : "Avoirs fournisseurs"}</TabsTrigger>)}</TabsList>
        {kinds.map((k) => (
          <TabsContent key={k} value={k}>
            <ErrorNote error={list.error} />
            <SimpleTable<Doc> rows={tab === k ? list.data?.items ?? null : null} page={page} total={list.data?.total} size={20} onPage={setPage} onRowClick={(r) => setOpen(r.id)} empty="Aucun document."
              columns={[
                { header: "N°", cell: (r) => r.number ?? <span className="text-muted-foreground">brouillon</span> },
                { header: "Date", cell: (r) => r.date },
                { header: purchase ? "Fournisseur" : "Client", cell: (r) => r.tier },
                { header: "Échéance", cell: (r) => <span className={r.overdue ? "font-medium text-destructive" : ""}>{r.due_date ?? "—"}</span> },
                { header: "Total TTC", className: "text-right", cell: (r) => <Num>{xof(r.total_ttc)}</Num> },
                { header: "Reste dû", className: "text-right", cell: (r) => <Num>{r.remaining == null ? "—" : xof(r.remaining)}</Num> },
                { header: "Statut", cell: (r) => <StatusPill status={r.status} /> },
              ]} />
          </TabsContent>))}
      </Tabs>

      <Sheet open={!!d} onOpenChange={(o) => !o && setOpen(null)}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-xl">
          {d && (
            <>
              <SheetHeader><SheetTitle>{d.kind_label} {d.number ?? "(brouillon)"}</SheetTitle>
                <SheetDescription>{d.tier} · {d.date}{d.reference ? ` · réf. ${d.reference}` : ""}</SheetDescription></SheetHeader>
              <div className="grid gap-4 px-4 pb-6 text-sm">
                <div className="flex gap-2"><StatusPill status={d.status} />{d.overdue && <Badge variant="destructive">Échue</Badge>}</div>
                <table className="w-full"><thead className="text-left text-xs text-muted-foreground"><tr><th className="py-1">Désignation</th><th className="text-right">Qté</th><th className="text-right">P.U.</th><th className="text-right">TVA</th><th className="text-right">HT</th></tr></thead>
                  <tbody>{d.lines?.map((l) => (<tr key={l.id} className="border-t"><td className="py-1.5">{l.label}<div className="text-xs text-muted-foreground">{l.account}</div></td>
                    <td className="text-right tabular-nums">{Number(l.quantity)}</td><td className="text-right tabular-nums">{xof(l.unit_price)}</td><td className="text-right">{l.vat_rate} %</td><td className="text-right tabular-nums">{xof(l.total_ht)}</td></tr>))}</tbody></table>
                <div className="ml-auto grid w-60 gap-1">
                  <div className="flex justify-between"><span>Total HT</span><Num>{xof(d.total_ht)}</Num></div>
                  <div className="flex justify-between"><span>TVA</span><Num>{xof(d.total_vat)}</Num></div>
                  <div className="flex justify-between border-t pt-1 font-semibold"><span>Total TTC</span><Num>{xof(d.total_ttc)}</Num></div>
                  {d.status !== "DRAFT" && d.kind !== "QUOTE" && <div className="flex justify-between text-muted-foreground"><span>Réglé</span><Num>{xof(d.paid)}</Num></div>}
                </div>
                <div className="flex flex-wrap gap-2">
                  {d.kind === "QUOTE" && d.status === "DRAFT" && can("accounting.entry") && <Btn onClick={() => act(`/invoices/${d.id}/send`, "POST", "Devis envoyé")}>Marquer envoyé</Btn>}
                  {d.kind === "QUOTE" && ["DRAFT", "SENT", "ACCEPTED"].includes(d.status) && can("accounting.entry") && <Btn onClick={() => act(`/invoices/${d.id}/convert`, "POST", "Facture créée en brouillon").then(() => setOpen(null))}>Convertir en facture</Btn>}
                  {d.kind === "QUOTE" && ["DRAFT", "SENT"].includes(d.status) && can("accounting.entry") && <Btn variant="outline" onClick={() => act(`/invoices/${d.id}/refuse`, "POST", "Devis refusé")}>Refusé</Btn>}
                  {d.kind !== "QUOTE" && d.status === "DRAFT" && can("accounting.validate") && (d.created_by_id === me?.id && me?.role !== "SUPER_ADMIN"
                    ? <span className="text-xs text-muted-foreground">Tu l&apos;as saisi : un autre valideur doit le valider.</span>
                    : <Btn onClick={() => act(`/invoices/${d.id}/validate`, "POST", "Document validé, écriture générée")}>Valider et comptabiliser</Btn>)}
                  {d.status === "DRAFT" && can("accounting.entry") && <Btn variant="outline" onClick={() => act(`/invoices/${d.id}`, "DELETE", "Brouillon supprimé").then(() => setOpen(null))}>Supprimer</Btn>}
                  {d.status === "VALIDATED" && d.kind !== "QUOTE" && can("accounting.entry") && <Btn onClick={() => setPay(true)}>{purchase ? "Régler" : "Encaisser"}</Btn>}
                  {d.status === "VALIDATED" && !d.paid && can("accounting.validate") && <Btn variant="destructive" onClick={() => setCancel(true)}>Annuler</Btn>}
                </div>
                {d.status === "VALIDATED" && d.paid > 0 && <p className="text-xs text-muted-foreground">Un règlement existe : pour corriger, émets un avoir.</p>}
              </div>
            </>)}
        </SheetContent>
      </Sheet>
      <ReasonDialog open={cancel} onOpenChange={setCancel} title="Annuler ce document ?" confirm="Annuler le document" destructive
        description="L'écriture est extournée (une contre-écriture validée) ; le document reste visible, annulé."
        onConfirm={async (reason) => { await call(`/invoices/${open}/cancel`, "POST", { reason }, "Document annulé"); refresh() }} />
      {pay && d && <PayDialog doc={d} meta={meta.data} purchase={purchase} onClose={() => setPay(false)} onDone={() => { setPay(false); refresh() }} />}
      {form && <DocForm kind={tab} purchase={purchase} accounts={accounts.data?.items ?? null} tiers={tiers.data?.items ?? null} meta={meta.data}
        onClose={() => setForm(false)} onSaved={() => { setForm(false); refresh() }} />}
    </AccPage>
  )
}

function PayDialog({ doc, meta, purchase, onClose, onDone }: { doc: Doc; meta: Meta | null; purchase: boolean; onClose: () => void; onDone: () => void }) {
  const [treasury, setTreasury] = React.useState("")
  const [amount, setAmount] = React.useState(String(doc.remaining ?? ""))
  const [date, setDate] = React.useState(today())
  const [ref, setRef] = React.useState("")
  const credit = doc.kind === "CREDIT_NOTE" || doc.kind === "PURCHASE_CREDIT"
  const kind = (purchase !== credit) ? "DISBURSEMENT" : "RECEIPT"
  return (
    <Dialog open onOpenChange={(o) => !o && onClose()}>
      <DialogContent>
        <DialogHeader><DialogTitle>{kind === "RECEIPT" ? "Encaissement" : "Décaissement"} — {doc.number}</DialogTitle>
          <DialogDescription>Reste dû : {xof(doc.remaining)} FCFA. Le règlement est saisi puis validé par une autre personne ; il lettre alors la facture.</DialogDescription></DialogHeader>
        <Field label="Banque ou caisse"><NativeSelect value={treasury} onChange={setTreasury}><option value="">Choisir…</option>{meta?.treasury.map((t) => <option key={t.id} value={t.id}>{t.label} ({t.account})</option>)}</NativeSelect></Field>
        <div className="grid grid-cols-2 gap-3">
          <Field label="Montant (FCFA)"><Input className="h-9" inputMode="numeric" value={amount} onChange={(e) => setAmount(e.target.value.replace(/\D/g, ""))} /></Field>
          <Field label="Date"><Input type="date" className="h-9" value={date} onChange={(e) => setDate(e.target.value)} /></Field>
        </div>
        <Field label="Référence (virement, chèque…)"><Input className="h-9" value={ref} onChange={(e) => setRef(e.target.value)} /></Field>
        <DialogFooter><Button variant="outline" onClick={onClose}>Annuler</Button>
          <Button disabled={!treasury || !amount} onClick={async () => {
            try { await call("/payments", "POST", { kind, payment_date: date, amount: Number(amount), treasury_account_id: Number(treasury), invoice_id: doc.id, reference: ref || null }, "Règlement saisi : à valider dans Trésorerie"); onDone() } catch { /* toast */ }
          }}>Enregistrer</Button></DialogFooter>
      </DialogContent>
    </Dialog>
  )
}

function DocForm({ kind, purchase, accounts, tiers, meta, onClose, onSaved }: { kind: string; purchase: boolean; accounts: Account[] | null; tiers: Tier[] | null; meta: Meta | null; onClose: () => void; onSaved: () => void }) {
  const defaultVat = meta?.vat_rates.find((v) => v.is_default)?.rate ?? 18
  const [tier, setTier] = React.useState("")
  const [date, setDate] = React.useState(today())
  const [due, setDue] = React.useState("")
  const [ref, setRef] = React.useState("")
  const [lines, setLines] = React.useState<FormLine[]>([{ label: "", quantity: "1", unit_price: "", account_id: null, vat_rate: String(defaultVat) }])
  const set = (i: number, p: Partial<FormLine>) => setLines(lines.map((l, j) => (j === i ? { ...l, ...p } : l)))
  const only = (a: Account) => (purchase ? [2, 3, 6].includes(a.class_no) : a.class_no === 7)
  const ht = lines.reduce((s, l) => s + Math.round(Number(l.quantity || 0) * Number(l.unit_price || 0)), 0)
  const vat = Math.round(lines.reduce((s, l) => s + Number(l.quantity || 0) * Number(l.unit_price || 0) * Number(l.vat_rate || 0) / 100, 0))
  async function save() {
    try {
      const payload = lines.map((l, i) => {
        if (!l.account_id || !l.label.trim() || !/^\d+$/.test(l.unit_price)) throw new Error(`Ligne ${i + 1} : désignation, compte et prix entier (FCFA) requis`)
        return { label: l.label, quantity: l.quantity || "1", unit_price: Number(l.unit_price), account_id: l.account_id, vat_rate: l.vat_rate || "0" }
      })
      await call("/invoices", "POST", { kind, tier_id: Number(tier), invoice_date: date, due_date: due || null, reference: ref || null, lines: payload }, "Brouillon enregistré")
      onSaved()
    } catch (e) { if ((e as Error).message.startsWith("Ligne")) toast.error((e as Error).message) }
  }
  return (
    <Dialog open onOpenChange={(o) => !o && onClose()}>
      <DialogContent className="max-h-[92vh] overflow-y-auto sm:max-w-4xl">
        <DialogHeader><DialogTitle>Nouveau : {KIND_NAMES[kind].toLowerCase()}</DialogTitle>
          <DialogDescription>Brouillon : l&apos;écriture n&apos;est générée qu&apos;à la validation. TVA par ligne (taux par défaut {defaultVat} %).</DialogDescription></DialogHeader>
        <div className="grid gap-3 sm:grid-cols-4">
          <Field label={purchase ? "Fournisseur" : "Client"} className="sm:col-span-2"><NativeSelect value={tier} onChange={setTier}><option value="">Choisir…</option>{tiers?.map((t) => <option key={t.id} value={t.id}>{t.code} — {t.name}</option>)}</NativeSelect></Field>
          <Field label="Date"><Input type="date" className="h-9" value={date} onChange={(e) => setDate(e.target.value)} /></Field>
          <Field label="Échéance (sinon délai du tiers)"><Input type="date" className="h-9" value={due} onChange={(e) => setDue(e.target.value)} /></Field>
          {purchase && <Field label="N° de la facture du fournisseur" className="sm:col-span-2"><Input className="h-9" value={ref} onChange={(e) => setRef(e.target.value)} /></Field>}
        </div>
        <div className="grid gap-2">
          {lines.map((l, i) => (
            <div key={i} className="grid gap-2 md:grid-cols-[2fr_minmax(11rem,1.6fr)_5rem_7rem_5rem_2rem]">
              <Input className="h-9" placeholder="Désignation" value={l.label} onChange={(e) => set(i, { label: e.target.value })} />
              <AccountPicker accounts={accounts} value={l.account_id} onChange={(id) => set(i, { account_id: id })} only={only} placeholder={purchase ? "Compte de charge" : "Compte de produit"} />
              <Input className="h-9 text-right" placeholder="Qté" inputMode="decimal" value={l.quantity} onChange={(e) => set(i, { quantity: e.target.value.replace(",", ".") })} />
              <Input className="h-9 text-right" placeholder="Prix unitaire" inputMode="numeric" value={l.unit_price} onChange={(e) => set(i, { unit_price: e.target.value.replace(/\D/g, "") })} />
              <Input className="h-9 text-right" placeholder="TVA %" inputMode="decimal" value={l.vat_rate} onChange={(e) => set(i, { vat_rate: e.target.value.replace(",", ".") })} />
              <Button type="button" variant="ghost" size="icon" className="size-9" disabled={lines.length === 1} onClick={() => setLines(lines.filter((_, j) => j !== i))}><IconTrash className="size-4" /></Button>
            </div>))}
          <Toolbar><Button type="button" variant="outline" size="sm" onClick={() => setLines([...lines, { label: "", quantity: "1", unit_price: "", account_id: null, vat_rate: String(defaultVat) }])}><IconPlus className="size-4" />Ligne</Button>
            <span className="ml-auto text-sm">HT <Num className="font-semibold">{xof(ht)}</Num> · TVA <Num className="font-semibold">{xof(vat)}</Num> · TTC <Num className="font-semibold">{xof(ht + vat)}</Num></span></Toolbar>
        </div>
        <DialogFooter><Button variant="outline" onClick={onClose}>Annuler</Button><Button disabled={!tier} onClick={save}>Enregistrer en brouillon</Button></DialogFooter>
      </DialogContent>
    </Dialog>
  )
}
