"use client"

import * as React from "react"
import Link from "next/link"
import { IconAlertTriangle, IconCash, IconReceipt, IconShoppingCart, IconTrendingDown, IconTrendingUp } from "@tabler/icons-react"
import { Bar, BarChart, CartesianGrid, XAxis } from "recharts"

import { AccPage, FyPicker, P, Toolbar, useFy, useMeta, xof, exportCsv, Btn, ErrorNote } from "@/components/accounting/acc"
import { ChartConfig, ChartContainer, ChartLegend, ChartLegendContent, ChartTooltip, ChartTooltipContent } from "@/components/ui/chart"
import { ActivityList, ChartCard, StatWidget } from "@/components/widgets"
import { useApi } from "@/lib/auth"

type Dash = {
  fiscal_year: { id: number; label: string; status: string }
  treasury_total: number; treasury: { id: number; label: string; kind: string; balance: number }[]
  revenue: number; expenses: number; result: number
  receivables: number; receivables_overdue: number; payables: number; payables_overdue: number
  monthly: { month: string; revenue: number; expenses: number }[]; drafts: number
}

const config = {
  revenue: { label: "Chiffre d'affaires", color: "var(--chart-1)" },
  expenses: { label: "Charges", color: "var(--chart-2)" },
} satisfies ChartConfig

export default function ReportingPage() {
  const meta = useMeta()
  const [fy, setFy] = useFy(meta.data)
  const dash = useApi<Dash>(fy ? `${P}/reports/dashboard?fiscal_year_id=${fy}` : null)
  const d = dash.data
  return (
    <AccPage title="Reporting et analyse" actions={<FyPicker meta={meta.data} value={fy} onChange={setFy} />}>
      <ErrorNote error={dash.error} />
      <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
        <StatWidget label="Trésorerie (FCFA)" value={d ? `${xof(d.treasury_total)}` : "…"} icon={IconCash} tone="info"
          hint={d ? `${d.treasury.length} compte(s) de banque ou de caisse` : undefined} />
        <StatWidget label="Chiffre d'affaires (FCFA)" value={d ? `${xof(d.revenue)}` : "…"} icon={IconTrendingUp} tone="success"
          hint={d ? `Exercice ${d.fiscal_year.label}` : undefined} />
        <StatWidget label="Charges (FCFA)" value={d ? `${xof(d.expenses)}` : "…"} icon={IconTrendingDown} tone="gold"
          hint={d ? `Résultat : ${xof(d.result)} FCFA` : undefined} />
        <StatWidget label="Brouillons à valider" value={d ? String(d.drafts) : "…"} icon={IconReceipt} tone="primary"
          hint={<Link href="/accounting/ecritures/" className="underline">Ouvrir les écritures</Link>} />
        <StatWidget label="Créances clients (FCFA)" value={d ? `${xof(d.receivables)}` : "…"} icon={IconShoppingCart} tone="primary"
          hint={d ? `dont échues : ${xof(d.receivables_overdue)} FCFA` : undefined}
          badge={d && d.receivables_overdue > 0 ? <span className="text-xs font-medium text-destructive">À relancer</span> : undefined} />
        <StatWidget label="Dettes fournisseurs (FCFA)" value={d ? `${xof(d.payables)}` : "…"} icon={IconAlertTriangle} tone="danger"
          hint={d ? `dont échues : ${xof(d.payables_overdue)} FCFA` : undefined} />
      </div>
      <div className="grid gap-4 xl:grid-cols-3">
        <ChartCard title="Chiffre d'affaires et charges par mois" description="Écritures validées de l'exercice" className="xl:col-span-2">
          {d && d.monthly.length > 0 ? (
            <ChartContainer config={config} className="aspect-auto h-[260px] w-full">
              <BarChart data={d.monthly}>
                <CartesianGrid vertical={false} />
                <XAxis dataKey="month" tickLine={false} axisLine={false} />
                <ChartTooltip content={<ChartTooltipContent />} />
                <ChartLegend content={<ChartLegendContent />} />
                <Bar dataKey="revenue" fill="var(--color-revenue)" radius={4} isAnimationActive={false} />
                <Bar dataKey="expenses" fill="var(--color-expenses)" radius={4} isAnimationActive={false} />
              </BarChart>
            </ChartContainer>
          ) : (
            <p className="py-10 text-center text-sm text-muted-foreground">{d ? "Aucune écriture validée sur cet exercice." : "Chargement…"}</p>
          )}
        </ChartCard>
        <ChartCard title="Soldes de trésorerie" description="Banques et caisses">
          {d && d.treasury.length > 0 ? (
            <ActivityList items={d.treasury.map((t) => ({
              key: String(t.id), title: t.label, meta: t.kind === "BANK" ? "Banque" : "Caisse", tone: t.balance < 0 ? "danger" : "info",
              trailing: <span className="text-sm font-semibold tabular-nums">{xof(t.balance)}</span>,
            }))} />
          ) : (
            <p className="py-10 text-center text-sm text-muted-foreground">{d ? "Aucun compte de trésorerie : crée-en un dans Trésorerie et caisses." : "Chargement…"}</p>
          )}
        </ChartCard>
      </div>
      <Toolbar>
        <Btn variant="outline" onClick={() => exportCsv(`/balance?fiscal_year_id=${fy}&format=csv`, "balance.csv")}>Exporter la balance (CSV)</Btn>
        <Btn variant="outline" onClick={() => exportCsv(`/reports/balance-sheet?fiscal_year_id=${fy}&format=csv`, "bilan.csv")}>Exporter le bilan (CSV)</Btn>
        <Btn variant="outline" onClick={() => exportCsv(`/reports/income-statement?fiscal_year_id=${fy}&format=csv`, "compte-de-resultat.csv")}>Exporter le compte de résultat (CSV)</Btn>
      </Toolbar>
    </AccPage>
  )
}
