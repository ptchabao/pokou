"use client"

import * as React from "react"
import { IconCircleCheck, IconAlertTriangle } from "@tabler/icons-react"

import { AccPage, Btn, ErrorNote, FyPicker, NativeSelect, Num, P, Tier, Toolbar, call, exportCsv, useFy, useMeta, xof } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { useApi, useAuth } from "@/lib/auth"

type Row = { id: number; code: string; label: string; open_debit: number; open_credit: number; debit: number; credit: number; balance_debit: number; balance_credit: number }
type Bal = { rows: Row[]; totals: Omit<Row, "id" | "code" | "label">; balanced: boolean }
type LLine = { id: number; date: string; number: string; label: string; reference: string | null; account: string; debit: number; credit: number; lettering: string | null }

function BalanceTable({ aux, fy }: { aux: boolean; fy: number | null }) {
  const bal = useApi<Bal>(fy ? `${P}/balance?fiscal_year_id=${fy}&auxiliary=${aux}` : null)
  const b = bal.data
  return (
    <div className="grid gap-3">
      <ErrorNote error={bal.error} />
      <div className="flex flex-wrap items-center justify-between gap-2">
        {b && (b.balanced
          ? <Badge variant="secondary" className="gap-1"><IconCircleCheck className="size-3.5" />{aux ? "Réconciliée avec les comptes collectifs" : "Équilibrée : total des débits = total des crédits"}</Badge>
          : <Badge variant="destructive" className="gap-1"><IconAlertTriangle className="size-3.5" />Déséquilibre détecté</Badge>)}
        <span className="text-xs text-muted-foreground">D = débit, C = crédit · report = à-nouveaux</span>
        <Btn variant="outline" onClick={() => exportCsv(`/balance?fiscal_year_id=${fy}&auxiliary=${aux}&format=csv`, "balance.csv")}>Exporter (CSV)</Btn>
      </div>
      <SimpleTable<Row> rows={b?.rows ?? null} empty="Aucune écriture validée sur cet exercice." searchPlaceholder="Compte ou libellé…" columns={[
        { header: aux ? "Tiers" : "Compte", sortValue: (r) => r.code, cell: (r) => <span className="font-mono">{r.code}</span> },
        { header: "Libellé", cell: (r) => r.label },
        { header: "Report D", className: "text-right", cell: (r) => <Num>{r.open_debit ? xof(r.open_debit) : ""}</Num> },
        { header: "Report C", className: "text-right", cell: (r) => <Num>{r.open_credit ? xof(r.open_credit) : ""}</Num> },
        { header: "Mouv. D", className: "text-right", cell: (r) => <Num>{r.debit ? xof(r.debit) : ""}</Num> },
        { header: "Mouv. C", className: "text-right", cell: (r) => <Num>{r.credit ? xof(r.credit) : ""}</Num> },
        { header: "Solde D", className: "text-right", cell: (r) => <Num className="font-medium">{r.balance_debit ? xof(r.balance_debit) : ""}</Num> },
        { header: "Solde C", className: "text-right", cell: (r) => <Num className="font-medium">{r.balance_credit ? xof(r.balance_credit) : ""}</Num> },
      ]} />
      {b && (
        <div className="flex flex-wrap items-center gap-x-5 gap-y-1 rounded-md border bg-muted/50 px-3 py-2 text-sm font-semibold">
          <span>Totaux</span>
          {([["Report D", b.totals.open_debit], ["Report C", b.totals.open_credit], ["Mouv. D", b.totals.debit], ["Mouv. C", b.totals.credit], ["Solde D", b.totals.balance_debit], ["Solde C", b.totals.balance_credit]] as [string, number][]).map(([l, v]) => <span key={l}>{l} : <Num>{xof(v)}</Num></span>)}
        </div>)}
    </div>
  )
}

function Lettering() {
  const { can } = useAuth()
  const tiers = useApi<{ items: Tier[] }>(`${P}/tiers`)
  const [tier, setTier] = React.useState("")
  const [shown, setShown] = React.useState<"open" | "lettered">("open")
  const lines = useApi<{ items: LLine[] }>(tier ? `${P}/lettering/lines?tier_id=${tier}&lettered=${shown === "lettered"}` : null)
  const [sel, setSel] = React.useState<number[]>([])
  React.useEffect(() => setSel([]), [tier, shown])
  const items = lines.data?.items ?? []
  const picked = items.filter((l) => sel.includes(l.id))
  const gap = picked.reduce((s, l) => s + l.debit - l.credit, 0)
  async function go(fn: () => Promise<unknown>) { try { await fn(); lines.reload(); setSel([]) } catch { /* toast */ } }
  return (
    <div className="grid gap-3">
      <Toolbar>
        <NativeSelect value={tier} onChange={setTier} className="w-72"><option value="">Choisir un tiers…</option>{tiers.data?.items.map((t) => <option key={t.id} value={t.id}>{t.code} — {t.name}</option>)}</NativeSelect>
        <NativeSelect value={shown} onChange={(v) => setShown(v as "open" | "lettered")} className="w-44"><option value="open">Lignes à lettrer</option><option value="lettered">Lignes lettrées</option></NativeSelect>
        {can("accounting.validate") && <Btn variant="outline" onClick={() => go(() => call("/lettering/auto", "POST", { tier_id: tier ? Number(tier) : null }, "Lettrage automatique effectué"))}>Lettrage automatique{tier ? "" : " (tous les tiers)"}</Btn>}
      </Toolbar>
      <p className="text-sm text-muted-foreground">Le lettrage automatique rapproche les lignes d&apos;un même tiers par référence identique (solde nul) puis par montants égaux et opposés. Le lettrage manuel exige un solde nul.</p>
      {tier ? (
        <>
          <SimpleTable<LLine> rows={lines.data ? items : null} empty="Aucune ligne." searchable={false} columns={[
            { header: "", cell: (l) => shown === "open" && can("accounting.validate") ? <input type="checkbox" checked={sel.includes(l.id)} onChange={(e) => setSel(e.target.checked ? [...sel, l.id] : sel.filter((x) => x !== l.id))} /> : null },
            { header: "Date", cell: (l) => l.date }, { header: "Pièce", cell: (l) => l.number }, { header: "Libellé", cell: (l) => l.label },
            { header: "Débit", className: "text-right", cell: (l) => <Num>{l.debit ? xof(l.debit) : ""}</Num> },
            { header: "Crédit", className: "text-right", cell: (l) => <Num>{l.credit ? xof(l.credit) : ""}</Num> },
            { header: "Lettre", cell: (l) => l.lettering ? (can("accounting.validate") ? <button className="underline" title="Délettrer" onClick={() => go(() => call(`/lettering/${l.lettering}`, "DELETE", undefined, "Délettré"))}>{l.lettering}</button> : l.lettering) : "" },
          ]} />
          {shown === "open" && can("accounting.validate") && (
            <div className="flex items-center gap-3 text-sm">
              <span>{picked.length} ligne(s) sélectionnée(s) · écart <Num className={gap === 0 && picked.length > 1 ? "font-semibold text-success" : "font-semibold"}>{xof(gap)}</Num></span>
              <Btn disabled={picked.length < 2 || gap !== 0} onClick={() => go(() => call("/lettering", "POST", { line_ids: sel }, "Lignes lettrées"))}>Lettrer la sélection</Btn>
            </div>)}
        </>
      ) : <p className="py-8 text-center text-sm text-muted-foreground">Choisis un tiers pour voir ses lignes.</p>}
    </div>
  )
}

export default function BalancePage() {
  const meta = useMeta()
  const [fy, setFy] = useFy(meta.data)
  return (
    <AccPage title="Balance et lettrage" actions={<FyPicker meta={meta.data} value={fy} onChange={setFy} />}>
      <Tabs defaultValue="general">
        <TabsList><TabsTrigger value="general">Balance générale</TabsTrigger><TabsTrigger value="aux">Balance auxiliaire</TabsTrigger><TabsTrigger value="lettering">Lettrage</TabsTrigger></TabsList>
        <TabsContent value="general"><BalanceTable aux={false} fy={fy} /></TabsContent>
        <TabsContent value="aux"><BalanceTable aux fy={fy} /></TabsContent>
        <TabsContent value="lettering"><Lettering /></TabsContent>
      </Tabs>
    </AccPage>
  )
}
