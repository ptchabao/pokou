"use client"

import * as React from "react"

import { AccPage, ErrorNote, Num, P, xof } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { StatWidget } from "@/components/widgets"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { useApi } from "@/lib/auth"
import { IconAlertTriangle, IconCash } from "@tabler/icons-react"

type Aged = { as_of: string; buckets: { key: string; label: string }[]; rows: ({ tier_id: number; tier: string; code: string; total: number } & Record<string, number | string>)[]; totals: Record<string, number> }
type Open = { id: number; number: string | null; tier: string; date: string; due_date: string | null; total_ttc: number; paid: number; remaining: number | null; overdue: boolean }

function Side({ side }: { side: "receivable" | "payable" }) {
  const aged = useApi<Aged>(`${P}/aged-balance?side=${side}`)
  const a = aged.data
  return (
    <div className="grid gap-3">
      <ErrorNote error={aged.error} />
      <h3 className="text-sm font-semibold">Balance âgée au {a?.as_of ?? "…"} (lignes non lettrées, par ancienneté d&apos;échéance)</h3>
      <SimpleTable rows={a?.rows ?? null} empty="Rien d'ouvert." searchable={false} columns={[
        { header: "Tiers", cell: (r) => <span>{r.tier} <span className="font-mono text-xs text-muted-foreground">{r.code}</span></span> },
        ...(a?.buckets ?? []).map((b) => ({ header: b.label, className: "text-right", cell: (r: Aged["rows"][number]) => <Num>{r[b.key] ? xof(r[b.key] as number) : ""}</Num> })),
        { header: "Total", className: "text-right", cell: (r) => <Num className="font-semibold">{xof(r.total)}</Num> },
      ]} />
      {a && <div className="flex flex-wrap gap-4 rounded-md border bg-muted/50 px-3 py-2 text-sm font-semibold">
        <span>Totaux</span>{a.buckets.map((b) => <span key={b.key}>{b.label} : <Num>{xof(a.totals[b.key])}</Num></span>)}<span>Total : <Num>{xof(a.totals.total)}</Num></span></div>}
    </div>
  )
}

export default function ReceivablesPage() {
  const open = useApi<{ receivables: Open[]; payables: Open[]; customer_credits: Open[]; supplier_credits: Open[] }>(`${P}/receivables-payables`)
  const o = open.data
  const sum = (l?: Open[]) => (l ?? []).reduce((s, d) => s + (d.remaining ?? 0), 0)
  const overdue = (l?: Open[]) => (l ?? []).filter((d) => d.overdue).reduce((s, d) => s + (d.remaining ?? 0), 0)
  const cols = (who: string) => [
    { header: "N°", cell: (r: Open) => r.number }, { header: who, cell: (r: Open) => r.tier }, { header: "Échéance", cell: (r: Open) => <span className={r.overdue ? "font-medium text-destructive" : ""}>{r.due_date ?? "—"}</span> },
    { header: "Total TTC", className: "text-right", cell: (r: Open) => <Num>{xof(r.total_ttc)}</Num> }, { header: "Reste dû", className: "text-right", cell: (r: Open) => <Num className="font-semibold">{xof(r.remaining)}</Num> },
  ]
  return (
    <AccPage title="Créances et dettes">
      <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
        <StatWidget label="Créances clients" value={`${xof(sum(o?.receivables))} FCFA`} icon={IconCash} tone="primary" hint={`${o?.receivables.length ?? 0} facture(s) ouverte(s)`} />
        <StatWidget label="Créances échues" value={`${xof(overdue(o?.receivables))} FCFA`} icon={IconAlertTriangle} tone="danger" />
        <StatWidget label="Dettes fournisseurs" value={`${xof(sum(o?.payables))} FCFA`} icon={IconCash} tone="gold" hint={`${o?.payables.length ?? 0} facture(s) ouverte(s)`} />
        <StatWidget label="Dettes échues" value={`${xof(overdue(o?.payables))} FCFA`} icon={IconAlertTriangle} tone="danger" />
      </div>
      <Tabs defaultValue="rec">
        <TabsList><TabsTrigger value="rec">Créances clients</TabsTrigger><TabsTrigger value="pay">Dettes fournisseurs</TabsTrigger><TabsTrigger value="aged1">Balance âgée clients</TabsTrigger><TabsTrigger value="aged2">Balance âgée fournisseurs</TabsTrigger></TabsList>
        <TabsContent value="rec"><SimpleTable rows={o?.receivables ?? null} empty="Aucune facture client ouverte." columns={cols("Client")} /></TabsContent>
        <TabsContent value="pay"><SimpleTable rows={o?.payables ?? null} empty="Aucune facture fournisseur ouverte." columns={cols("Fournisseur")} /></TabsContent>
        <TabsContent value="aged1"><Side side="receivable" /></TabsContent>
        <TabsContent value="aged2"><Side side="payable" /></TabsContent>
      </Tabs>
    </AccPage>
  )
}
