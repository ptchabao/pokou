"use client"

import * as React from "react"

import { AccPage, Btn, ErrorNote, Field, NativeSelect, Num, P, Toolbar, call, useMeta, xof } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Textarea } from "@/components/ui/textarea"
import { useApi, useAuth } from "@/lib/auth"

type St = { id: number; label: string; treasury_account_id: number; imported_at: string; lines: number; matched: number; total: number }
type BL = { id: number; date: string; label: string; amount: number; reference: string | null; matched_line_id: number | null }
type StDetail = St & { items: BL[]; ledger_balance: number; ledger_unmatched: { id: number; date: string; label: string; amount: number; number: string }[] }
type Cand = { id: number; date: string; label: string; number: string; amount: number }

export default function ReconciliationPage() {
  const { can } = useAuth()
  const meta = useMeta()
  const list = useApi<{ items: St[] }>(`${P}/bank/statements`)
  const [open, setOpen] = React.useState<number | null>(null)
  const det = useApi<StDetail>(open ? `${P}/bank/statements/${open}` : null)
  const [imp, setImp] = React.useState(false)
  const [f, setF] = React.useState({ treasury: "", label: "", content: "" })
  const [pick, setPick] = React.useState<BL | null>(null)
  const cands = useApi<{ items: Cand[] }>(pick ? `${P}/bank/lines/${pick.id}/candidates` : null)
  const banks = meta.data?.treasury.filter((t) => t.kind === "BANK") ?? []
  const refresh = () => { list.reload(); det.reload() }
  async function importCsv() {
    try { const r = await call<St>("/bank/statements/import", "POST", { treasury_account_id: Number(f.treasury), label: f.label, content: f.content }, "Relevé importé"); setImp(false); setF({ ...f, content: "", label: "" }); list.reload(); setOpen(r.id) } catch { /* toast */ }
  }
  const d = open ? det.data : null
  return (
    <AccPage title="Rapprochement bancaire" actions={can("accounting.entry") ? <Btn onClick={() => setImp(true)}>Importer un relevé (CSV)</Btn> : undefined}>
      <p className="text-sm text-muted-foreground">Rapprochement manuel : chaque ligne du relevé se rapproche d&apos;une ligne validée du compte de banque, de même montant et de même sens. CSV attendu : date;libellé;montant (positif = entrée) ou colonnes débit et crédit, référence facultative.</p>
      <ErrorNote error={list.error} />
      {!d ? (
        <SimpleTable<St> rows={list.data?.items ?? null} onRowClick={(s) => setOpen(s.id)} empty="Aucun relevé importé." columns={[
          { header: "Relevé", cell: (s) => s.label }, { header: "Importé le", cell: (s) => s.imported_at.slice(0, 10) },
          { header: "Lignes", cell: (s) => s.lines }, { header: "Rapprochées", cell: (s) => <Badge variant={s.matched === s.lines ? "secondary" : "outline"}>{s.matched} / {s.lines}</Badge> },
          { header: "Total du relevé", className: "text-right", cell: (s) => <Num>{xof(s.total)}</Num> }]} />
      ) : (
        <div className="grid gap-4">
          <Toolbar><Btn variant="outline" onClick={() => setOpen(null)}>← Tous les relevés</Btn>
            <span className="text-sm">{d.label} · {d.matched}/{d.lines} rapprochées · solde comptable du compte <Num className="font-semibold">{xof(d.ledger_balance)}</Num></span></Toolbar>
          <div className="grid gap-4 xl:grid-cols-2">
            <div className="grid gap-2"><h3 className="text-sm font-semibold">Lignes du relevé</h3>
              <SimpleTable<BL> rows={d.items} searchable={false} empty="Vide" columns={[
                { header: "Date", cell: (l) => l.date }, { header: "Libellé", cell: (l) => l.label },
                { header: "Montant", className: "text-right", cell: (l) => <Num className={l.amount < 0 ? "text-destructive" : ""}>{xof(l.amount)}</Num> },
                { header: "", cell: (l) => l.matched_line_id
                  ? <span className="flex items-center gap-1"><Badge variant="secondary">Rapprochée</Badge>{can("accounting.entry") && <Button size="sm" variant="ghost" onClick={async () => { try { await call(`/bank/lines/${l.id}/match`, "DELETE", undefined, "Rapprochement défait"); refresh() } catch { /* toast */ } }}>Défaire</Button>}</span>
                  : can("accounting.entry") ? <Button size="sm" variant="outline" onClick={() => setPick(l)}>Rapprocher</Button> : null }]} /></div>
            <div className="grid gap-2"><h3 className="text-sm font-semibold">Écritures du compte non rapprochées</h3>
              <SimpleTable rows={d.ledger_unmatched} searchable={false} empty="Tout est rapproché." columns={[
                { header: "Date", cell: (l) => l.date }, { header: "Pièce", cell: (l) => l.number }, { header: "Libellé", cell: (l) => l.label },
                { header: "Montant", className: "text-right", cell: (l) => <Num>{xof(l.amount)}</Num> }]} /></div>
          </div>
        </div>)}

      <Dialog open={!!pick} onOpenChange={(o) => !o && setPick(null)}>
        <DialogContent>
          <DialogHeader><DialogTitle>Rapprocher « {pick?.label} »</DialogTitle><DialogDescription>{pick ? `${xof(pick.amount)} FCFA le ${pick.date}` : ""} — écritures de même montant à ± 10 jours.</DialogDescription></DialogHeader>
          {cands.data?.items.length === 0 && <p className="text-sm text-muted-foreground">Aucune écriture correspondante. Saisis et valide d&apos;abord l&apos;écriture de banque manquante.</p>}
          <div className="grid gap-2">{cands.data?.items.map((c) => (
            <div key={c.id} className="flex items-center justify-between gap-2 rounded-md border p-2 text-sm"><span>{c.date} · {c.number} · {c.label}</span>
              <Button size="sm" onClick={async () => { try { await call(`/bank/lines/${pick!.id}/match`, "POST", { entry_line_id: c.id }, "Ligne rapprochée"); setPick(null); refresh() } catch { /* toast */ } }}>Choisir</Button></div>))}</div>
        </DialogContent>
      </Dialog>
      <Dialog open={imp} onOpenChange={setImp}>
        <DialogContent className="sm:max-w-2xl">
          <DialogHeader><DialogTitle>Importer un relevé</DialogTitle><DialogDescription>Colle le contenu du fichier CSV ou charge-le. Tout ou rien : une ligne illisible refuse l&apos;import.</DialogDescription></DialogHeader>
          <Field label="Compte de banque"><NativeSelect value={f.treasury} onChange={(v) => setF({ ...f, treasury: v })}><option value="">Choisir…</option>{banks.map((t) => <option key={t.id} value={t.id}>{t.label} ({t.account})</option>)}</NativeSelect></Field>
          <Field label="Nom du relevé"><Input className="h-9" value={f.label} onChange={(e) => setF({ ...f, label: e.target.value })} placeholder="Relevé de mars" /></Field>
          <Field label="Fichier CSV"><Input type="file" accept=".csv,text/csv" className="h-9" onChange={async (e) => { const file = e.target.files?.[0]; if (file) setF({ ...f, content: await file.text() }) }} /></Field>
          <Textarea rows={7} className="font-mono text-xs" placeholder={"date;libellé;montant;référence\n12/03/2026;VIR CLIENT;250000;R1"} value={f.content} onChange={(e) => setF({ ...f, content: e.target.value })} />
          <DialogFooter><Button variant="outline" onClick={() => setImp(false)}>Annuler</Button><Button disabled={!f.treasury || f.label.trim().length < 2 || f.content.length < 10} onClick={importCsv}>Importer</Button></DialogFooter>
        </DialogContent>
      </Dialog>
    </AccPage>
  )
}
