"use client"

import * as React from "react"
import { IconCircleCheck, IconAlertTriangle } from "@tabler/icons-react"

import { AccPage, Btn, ErrorNote, FyPicker, Num, P, StatementRow, exportCsv, useFy, useMeta, xof } from "@/components/accounting/acc"
import { Badge } from "@/components/ui/badge"
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { useApi } from "@/lib/auth"

type Sheet = {
  assets: { title: string; net: number; items: { label: string; gross: number; depreciation: number; net: number }[] }[]
  liabilities: { title: string; amount: number; items: { label: string; amount: number }[] }[]
  total_assets: number; total_liabilities: number; result: number; balanced: boolean
}
type Income = { lines: { label: string; amount: number; subtotal: boolean }[]; result: number; check: boolean }

export default function StatementsPage() {
  const meta = useMeta()
  const [fy, setFy] = useFy(meta.data)
  const bs = useApi<Sheet>(fy ? `${P}/reports/balance-sheet?fiscal_year_id=${fy}` : null)
  const inc = useApi<Income>(fy ? `${P}/reports/income-statement?fiscal_year_id=${fy}` : null)
  const b = bs.data
  return (
    <AccPage title="États financiers" actions={<FyPicker meta={meta.data} value={fy} onChange={setFy} />}>
      <p className="text-sm text-muted-foreground">Bilan et compte de résultat SYSCOHADA (rubriques regroupées à partir des classes 1 à 8, écritures validées). Les soldes de tiers et de trésorerie sont classés à l&apos;actif ou au passif selon leur sens. Montants en FCFA.</p>
      <Tabs defaultValue="bilan">
        <TabsList><TabsTrigger value="bilan">Bilan</TabsTrigger><TabsTrigger value="resultat">Compte de résultat</TabsTrigger></TabsList>
        <TabsContent value="bilan" className="grid gap-4">
          <ErrorNote error={bs.error} />
          <div className="flex flex-wrap items-center justify-between gap-2">
            {b && (b.balanced ? <Badge variant="secondary" className="gap-1"><IconCircleCheck className="size-3.5" />Le bilan s&apos;équilibre : actif {xof(b.total_assets)} = passif {xof(b.total_liabilities)}</Badge>
              : <Badge variant="destructive" className="gap-1"><IconAlertTriangle className="size-3.5" />Bilan déséquilibré</Badge>)}
            <Btn variant="outline" onClick={() => exportCsv(`/reports/balance-sheet?fiscal_year_id=${fy}&format=csv`, "bilan.csv")}>Exporter (CSV)</Btn>
          </div>
          <div className="grid gap-4 xl:grid-cols-2">
            <Card><CardHeader><CardTitle>Actif</CardTitle></CardHeader><CardContent>
              <div className="grid grid-cols-[1fr_auto_auto_auto] gap-x-4 border-b pb-1 text-xs text-muted-foreground"><span /><span className="text-right">Brut</span><span className="text-right">Amort.</span><span className="text-right">Net</span></div>
              {b?.assets.map((s) => (
                <div key={s.title} className="mb-3">
                  <StatementRow label={s.title} amount={s.net} strong />
                  {s.items.filter((i) => i.gross || i.depreciation || i.net).map((i) => (
                    <div key={i.label} className="grid grid-cols-[1fr_auto_auto_auto] items-baseline gap-x-4 border-b py-1.5 pl-4 text-sm"><span>{i.label}</span>
                      <Num className="text-right text-muted-foreground">{xof(i.gross)}</Num><Num className="text-right text-muted-foreground">{xof(i.depreciation)}</Num><Num className="text-right">{xof(i.net)}</Num></div>))}
                </div>))}
              {b && <StatementRow label="TOTAL ACTIF" amount={b.total_assets} strong />}
            </CardContent></Card>
            <Card><CardHeader><CardTitle>Passif</CardTitle></CardHeader><CardContent>
              {b?.liabilities.map((s) => (
                <div key={s.title} className="mb-3">
                  <StatementRow label={s.title} amount={s.amount} strong />
                  {s.items.filter((i) => i.amount || i.label.startsWith("Résultat")).map((i) => <StatementRow key={i.label} label={i.label} amount={i.amount} indent />)}
                </div>))}
              {b && <StatementRow label="TOTAL PASSIF" amount={b.total_liabilities} strong />}
            </CardContent></Card>
          </div>
        </TabsContent>
        <TabsContent value="resultat" className="grid gap-4">
          <ErrorNote error={inc.error} />
          <div className="flex justify-end"><Btn variant="outline" onClick={() => exportCsv(`/reports/income-statement?fiscal_year_id=${fy}&format=csv`, "compte-de-resultat.csv")}>Exporter (CSV)</Btn></div>
          <Card><CardHeader><CardTitle>Compte de résultat</CardTitle></CardHeader><CardContent>
            <p className="mb-2 text-xs text-muted-foreground">Produits en positif, charges entre parenthèses ; résultat = produits − charges. Lisible aussi pour un exercice clos.</p>
            {inc.data?.lines.filter((l) => l.subtotal || l.amount !== 0).map((l) => <StatementRow key={l.label} label={l.label} amount={l.amount} strong={l.subtotal} indent={!l.subtotal} />)}
            {inc.data && inc.data.lines.every((l) => l.amount === 0) && <p className="py-6 text-center text-sm text-muted-foreground">Aucune écriture de gestion validée sur cet exercice.</p>}
          </CardContent></Card>
        </TabsContent>
      </Tabs>
    </AccPage>
  )
}
