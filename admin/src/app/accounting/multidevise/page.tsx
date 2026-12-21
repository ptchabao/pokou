"use client"

import * as React from "react"

import { AccPage, Btn, ErrorNote, Field, NativeSelect, Num, P, call } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { Alert, AlertDescription, AlertTitle } from "@/components/ui/alert"
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { api } from "@/lib/api"
import { useApi, useAuth } from "@/lib/auth"

type Cur = { code: string; label: string; decimals: number; is_base: boolean; rate: string | null; rate_date: string | null }
type Rate = { id: number; currency: string; date: string; rate: string }
const today = () => new Date().toISOString().slice(0, 10)

export default function MultiCurrencyPage() {
  const { can } = useAuth()
  const cur = useApi<{ items: Cur[]; rates: Rate[] }>(`${P}/currencies`)
  const [r, setR] = React.useState({ currency: "EUR", date: today(), rate: "" })
  const [c, setC] = React.useState({ code: "", label: "", decimals: "2" })
  const [conv, setConv] = React.useState({ amount: "100", from: "EUR", to: "XOF" })
  const [out, setOut] = React.useState<string | null>(null)
  const foreign = cur.data?.items.filter((x) => !x.is_base) ?? []
  async function go(fn: () => Promise<unknown>) { try { await fn(); cur.reload() } catch { /* toast */ } }
  async function convert() {
    try { const x = await api<{ amount: string; currency: string }>(`${P}/convert?amount=${encodeURIComponent(conv.amount)}&from=${conv.from}&to=${conv.to}`); setOut(`${new Intl.NumberFormat("fr-FR").format(Number(x.amount))} ${x.currency}`) }
    catch (e) { setOut((e as Error).message) }
  }
  return (
    <AccPage title="Multidevise">
      <Alert><AlertTitle>Devise de tenue : XOF (franc CFA, 0 décimale)</AlertTitle>
        <AlertDescription>Les écritures sont tenues en francs CFA entiers. Les devises étrangères et leurs taux (XOF pour 1 unité) servent à convertir. La saisie de pièces en devise, les écarts de change et la réévaluation de fin d&apos;exercice viendront plus tard : rien n&apos;est calculé automatiquement aujourd&apos;hui.</AlertDescription></Alert>
      <ErrorNote error={cur.error} />
      <div className="grid gap-4 xl:grid-cols-2">
        <Card><CardHeader><CardTitle>Devises et dernier taux</CardTitle></CardHeader><CardContent>
          <SimpleTable<Cur> rows={cur.data?.items ?? null} searchable={false} columns={[
            { header: "Code", cell: (x) => <b>{x.code}</b> }, { header: "Devise", cell: (x) => x.label }, { header: "Décimales", cell: (x) => x.decimals },
            { header: "Taux (XOF)", className: "text-right", cell: (x) => <Num>{x.rate ?? "—"}</Num> }, { header: "Au", cell: (x) => x.rate_date ?? "" }]} />
          {can("accounting.settings") && (
            <div className="mt-3 flex flex-wrap items-end gap-2">
              <Field label="Code (3 lettres)"><Input className="h-9 w-24" maxLength={3} value={c.code} onChange={(e) => setC({ ...c, code: e.target.value.toUpperCase() })} /></Field>
              <Field label="Libellé"><Input className="h-9" value={c.label} onChange={(e) => setC({ ...c, label: e.target.value })} /></Field>
              <Field label="Décimales"><Input className="h-9 w-20" inputMode="numeric" value={c.decimals} onChange={(e) => setC({ ...c, decimals: e.target.value.replace(/\D/g, "") })} /></Field>
              <Btn disabled={c.code.length !== 3 || c.label.trim().length < 2} onClick={() => go(() => call("/currencies", "POST", { code: c.code, label: c.label, decimals: Number(c.decimals) }, "Devise ajoutée"))}>Ajouter</Btn>
            </div>)}
        </CardContent></Card>
        <Card><CardHeader><CardTitle>Taux de change</CardTitle><CardDescription>Combien de XOF pour 1 unité de la devise, à une date.</CardDescription></CardHeader><CardContent>
          {can("accounting.settings") && (
            <div className="mb-3 flex flex-wrap items-end gap-2">
              <Field label="Devise"><NativeSelect value={r.currency} onChange={(v) => setR({ ...r, currency: v })} className="w-28">{foreign.map((x) => <option key={x.code}>{x.code}</option>)}</NativeSelect></Field>
              <Field label="Date"><Input type="date" className="h-9" value={r.date} onChange={(e) => setR({ ...r, date: e.target.value })} /></Field>
              <Field label="Taux"><Input className="h-9 w-32" inputMode="decimal" value={r.rate} onChange={(e) => setR({ ...r, rate: e.target.value.replace(",", ".") })} /></Field>
              <Btn disabled={!r.rate} onClick={() => go(() => call("/rates", "POST", { currency: r.currency, rate_date: r.date, rate: r.rate }, "Taux enregistré"))}>Enregistrer</Btn>
            </div>)}
          <SimpleTable<Rate> rows={cur.data?.rates ?? null} searchable={false} empty="Aucun taux saisi." columns={[{ header: "Date", cell: (x) => x.date }, { header: "Devise", cell: (x) => x.currency }, { header: "Taux", className: "text-right", cell: (x) => <Num>{x.rate}</Num> }]} />
        </CardContent></Card>
      </div>
      <Card><CardHeader><CardTitle>Convertisseur</CardTitle><CardDescription>Au dernier taux connu.</CardDescription></CardHeader>
        <CardContent className="flex flex-wrap items-end gap-3">
          <Field label="Montant"><Input className="h-9 w-32" inputMode="decimal" value={conv.amount} onChange={(e) => setConv({ ...conv, amount: e.target.value.replace(",", ".") })} /></Field>
          <Field label="De"><NativeSelect value={conv.from} onChange={(v) => setConv({ ...conv, from: v })} className="w-28">{cur.data?.items.map((x) => <option key={x.code}>{x.code}</option>)}</NativeSelect></Field>
          <Field label="Vers"><NativeSelect value={conv.to} onChange={(v) => setConv({ ...conv, to: v })} className="w-28">{cur.data?.items.map((x) => <option key={x.code}>{x.code}</option>)}</NativeSelect></Field>
          <Btn onClick={convert}>Convertir</Btn>{out && <span className="text-sm font-semibold">{out}</span>}
        </CardContent></Card>
    </AccPage>
  )
}
