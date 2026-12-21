"use client"

import * as React from "react"
import { IconPlus } from "@tabler/icons-react"
import { toast } from "sonner"

import { AccPage, Account, AccountPicker, Btn, ErrorNote, Field, Num, P, call, useAccounts, xof } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { Button } from "@/components/ui/button"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Sheet, SheetContent, SheetDescription, SheetHeader, SheetTitle } from "@/components/ui/sheet"
import { useApi, useAuth } from "@/lib/auth"

type Asset = { id: number; code: string; label: string; acquisition_date: string; service_date: string; cost: number; residual_value: number; life_months: number; depreciated: number; net: number; posted: number; schedule?: { period: string; amount: number; entry_id: number | null }[] }
const today = () => new Date().toISOString().slice(0, 10)

export default function AssetsPage() {
  const { can } = useAuth()
  const list = useApi<{ items: Asset[]; total_cost: number; total_net: number; as_of: string }>(`${P}/assets`)
  const accounts = useAccounts()
  const [open, setOpen] = React.useState<number | null>(null)
  const detail = useApi<Asset>(open ? `${P}/assets/${open}` : null)
  const [add, setAdd] = React.useState(false)
  const [run, setRun] = React.useState(false)
  const [f, setF] = React.useState({ code: "", label: "", acq: today(), service: today(), cost: "", residual: "0", months: "60", account: null as number | null })
  const [through, setThrough] = React.useState(today())
  async function go(fn: () => Promise<unknown>, after: () => void) { try { await fn(); after(); list.reload() } catch { /* toast */ } }
  return (
    <AccPage title="Immobilisations" actions={<>
      {can("accounting.entry") && <Btn variant="outline" onClick={() => setRun(true)}>Générer les dotations</Btn>}
      {can("accounting.settings") && <Btn onClick={() => setAdd(true)}><IconPlus className="size-4" />Immobilisation</Btn>}</>}>
      <p className="text-sm text-muted-foreground">Amortissement linéaire mensuel dès le mois de mise en service (le dernier mois absorbe l&apos;arrondi). Les dotations échues sont regroupées en un brouillon du journal OD (Dr 681x / Cr 28x), validé ensuite par une autre personne.</p>
      <ErrorNote error={list.error} />
      <SimpleTable<Asset> rows={list.data?.items ?? null} empty="Aucune immobilisation." onRowClick={(a) => setOpen(a.id)} columns={[
        { header: "Code", cell: (a) => a.code }, { header: "Désignation", cell: (a) => a.label }, { header: "Mise en service", cell: (a) => a.service_date },
        { header: "Durée", cell: (a) => `${a.life_months} mois` },
        { header: "Coût", className: "text-right", cell: (a) => <Num>{xof(a.cost)}</Num> },
        { header: "Amorti à ce jour", className: "text-right", cell: (a) => <Num>{xof(a.depreciated)}</Num> },
        { header: "Comptabilisé", className: "text-right", cell: (a) => <Num>{xof(a.posted)}</Num> },
        { header: "Valeur nette", className: "text-right", cell: (a) => <Num className="font-semibold">{xof(a.net)}</Num> }]} />
      {list.data && <p className="text-sm font-semibold">Total : coût <Num>{xof(list.data.total_cost)}</Num> · valeur nette au {list.data.as_of} <Num>{xof(list.data.total_net)}</Num></p>}

      <Sheet open={!!(open && detail.data)} onOpenChange={(o) => !o && setOpen(null)}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-lg">
          {detail.data && <>
            <SheetHeader><SheetTitle>{detail.data.code} — {detail.data.label}</SheetTitle><SheetDescription>Plan d&apos;amortissement linéaire sur {detail.data.life_months} mois</SheetDescription></SheetHeader>
            <table className="mx-4 mb-6 text-sm"><thead className="text-left text-xs text-muted-foreground"><tr><th className="py-1">Mois</th><th className="text-right">Dotation</th><th className="pl-4">État</th></tr></thead>
              <tbody>{detail.data.schedule?.map((s) => <tr key={s.period} className="border-t"><td className="py-1">{s.period.slice(0, 7)}</td><td className="text-right tabular-nums">{xof(s.amount)}</td><td className="pl-4 text-xs text-muted-foreground">{s.entry_id ? "Comptabilisée" : "À comptabiliser"}</td></tr>)}</tbody></table>
          </>}
        </SheetContent>
      </Sheet>

      <Dialog open={add} onOpenChange={setAdd}>
        <DialogContent>
          <DialogHeader><DialogTitle>Nouvelle immobilisation</DialogTitle><DialogDescription>L&apos;acquisition elle-même se comptabilise par une écriture (facture d&apos;achat sur un compte de classe 2, ou saisie). Ici on suit l&apos;amortissement.</DialogDescription></DialogHeader>
          <div className="grid grid-cols-2 gap-3">
            <Field label="Code"><Input className="h-9" value={f.code} onChange={(e) => setF({ ...f, code: e.target.value })} /></Field>
            <Field label="Désignation"><Input className="h-9" value={f.label} onChange={(e) => setF({ ...f, label: e.target.value })} /></Field>
            <Field label="Date d'acquisition"><Input type="date" className="h-9" value={f.acq} onChange={(e) => setF({ ...f, acq: e.target.value })} /></Field>
            <Field label="Mise en service"><Input type="date" className="h-9" value={f.service} onChange={(e) => setF({ ...f, service: e.target.value })} /></Field>
            <Field label="Coût (FCFA)"><Input className="h-9" inputMode="numeric" value={f.cost} onChange={(e) => setF({ ...f, cost: e.target.value.replace(/\D/g, "") })} /></Field>
            <Field label="Valeur résiduelle"><Input className="h-9" inputMode="numeric" value={f.residual} onChange={(e) => setF({ ...f, residual: e.target.value.replace(/\D/g, "") })} /></Field>
            <Field label="Durée (mois)"><Input className="h-9" inputMode="numeric" value={f.months} onChange={(e) => setF({ ...f, months: e.target.value.replace(/\D/g, "") })} /></Field>
            <Field label="Compte d'immobilisation (classe 2)"><AccountPicker accounts={accounts.data?.items ?? null} value={f.account} onChange={(id) => setF({ ...f, account: id })} only={(a: Account) => a.class_no === 2 && !a.code.startsWith("28") && !a.code.startsWith("29")} /></Field>
          </div>
          <DialogFooter><Button variant="outline" onClick={() => setAdd(false)}>Annuler</Button>
            <Button disabled={!f.code || !f.label || !f.cost || !f.account || !f.months} onClick={() => go(() => call("/assets", "POST", {
              code: f.code, label: f.label, acquisition_date: f.acq, service_date: f.service, cost: Number(f.cost), residual_value: Number(f.residual || 0), life_months: Number(f.months), asset_account_id: f.account }, "Immobilisation créée"), () => setAdd(false))}>Créer</Button></DialogFooter>
        </DialogContent>
      </Dialog>
      <Dialog open={run} onOpenChange={setRun}>
        <DialogContent>
          <DialogHeader><DialogTitle>Générer les dotations aux amortissements</DialogTitle><DialogDescription>Tous les mois échus jusqu&apos;à cette date et non encore comptabilisés sont regroupés dans un brouillon à valider. Relancer ne crée aucun doublon.</DialogDescription></DialogHeader>
          <Field label="Jusqu'au"><Input type="date" className="h-9" value={through} onChange={(e) => setThrough(e.target.value)} /></Field>
          <DialogFooter><Button variant="outline" onClick={() => setRun(false)}>Annuler</Button>
            <Button onClick={() => go(async () => { const r = await call<{ entry: unknown; message: string | null }>("/assets/depreciation/run", "POST", { through }); if (!r.entry) toast.info(r.message ?? "Rien à comptabiliser"); else toast.success("Brouillon de dotations créé : à valider dans Écritures") }, () => setRun(false))}>Générer</Button></DialogFooter>
        </DialogContent>
      </Dialog>
    </AccPage>
  )
}
