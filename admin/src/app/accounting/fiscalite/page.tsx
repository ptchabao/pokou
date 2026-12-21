"use client"

import * as React from "react"

import { AccPage, Btn, ErrorNote, Field, Num, P, Toolbar, exportCsv, xof } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { StatWidget } from "@/components/widgets"
import { IconReceiptTax, IconCash, IconScale } from "@tabler/icons-react"
import { Input } from "@/components/ui/input"
import { useApi } from "@/lib/auth"

type Vat = { start: string; end: string; collected: { code: string; label: string; amount: number }[]; deductible: { code: string; label: string; amount: number }[]
  total_collected: number; total_deductible: number; vat_due: number; vat_credit: number; sales_ht: number }

const monthStart = () => { const d = new Date(); return new Date(d.getFullYear(), d.getMonth(), 1).toLocaleDateString("sv-SE") }
const monthEnd = () => { const d = new Date(); return new Date(d.getFullYear(), d.getMonth() + 1, 0).toLocaleDateString("sv-SE") }

export default function TaxPage() {
  const [start, setStart] = React.useState(monthStart())
  const [end, setEnd] = React.useState(monthEnd())
  const vat = useApi<Vat>(start && end && start <= end ? `${P}/reports/vat?start=${start}&end=${end}` : null)
  const v = vat.data
  const rows = (l: Vat["collected"]) => l
  return (
    <AccPage title="Fiscalité">
      <p className="text-sm text-muted-foreground">Déclaration de TVA calculée depuis les écritures validées : TVA collectée (comptes 443) − TVA récupérable (comptes 445). Un solde négatif est un crédit de TVA. Le document officiel se remplit sur le portail de l&apos;administration fiscale du pays.</p>
      <Toolbar>
        <Field label="Du"><Input type="date" className="h-9" value={start} onChange={(e) => setStart(e.target.value)} /></Field>
        <Field label="Au"><Input type="date" className="h-9" value={end} onChange={(e) => setEnd(e.target.value)} /></Field>
        <Btn variant="outline" onClick={() => exportCsv(`/reports/vat?start=${start}&end=${end}&format=csv`, "declaration-tva.csv")}>Exporter (CSV)</Btn>
      </Toolbar>
      <ErrorNote error={vat.error} />
      <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
        <StatWidget label="Chiffre d'affaires HT" value={`${xof(v?.sales_ht)} FCFA`} icon={IconCash} tone="info" hint="Comptes 70" />
        <StatWidget label="TVA collectée" value={`${xof(v?.total_collected)} FCFA`} icon={IconReceiptTax} tone="primary" />
        <StatWidget label="TVA récupérable" value={`${xof(v?.total_deductible)} FCFA`} icon={IconReceiptTax} tone="gold" />
        <StatWidget label={v && v.vat_credit > 0 ? "Crédit de TVA" : "TVA due"} value={`${xof(v ? (v.vat_credit > 0 ? v.vat_credit : v.vat_due) : 0)} FCFA`} icon={IconScale} tone={v && v.vat_credit > 0 ? "success" : "danger"} />
      </div>
      <div className="grid gap-4 xl:grid-cols-2">
        <div className="grid gap-2"><h3 className="text-sm font-semibold">TVA collectée (443)</h3>
          <SimpleTable rows={v ? rows(v.collected) : null} searchable={false} empty="Aucune TVA collectée sur la période." columns={[{ header: "Compte", cell: (r) => r.code }, { header: "Libellé", cell: (r) => r.label }, { header: "Montant", className: "text-right", cell: (r) => <Num>{xof(r.amount)}</Num> }]} /></div>
        <div className="grid gap-2"><h3 className="text-sm font-semibold">TVA récupérable (445)</h3>
          <SimpleTable rows={v ? rows(v.deductible) : null} searchable={false} empty="Aucune TVA récupérable sur la période." columns={[{ header: "Compte", cell: (r) => r.code }, { header: "Libellé", cell: (r) => r.label }, { header: "Montant", className: "text-right", cell: (r) => <Num>{xof(r.amount)}</Num> }]} /></div>
      </div>
    </AccPage>
  )
}
