"use client"

import * as React from "react"
import { IconPlus } from "@tabler/icons-react"

import { AccPage, Btn, ErrorNote, Field, FyPicker, Num, P, call, useFy, useMeta, xof } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { Button } from "@/components/ui/button"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { useApi, useAuth } from "@/lib/auth"

type CC = { id: number; code: string; label: string; revenue: number; expenses: number; result: number }

export default function AnalyticsPage() {
  const { can } = useAuth()
  const meta = useMeta()
  const [fy, setFy] = useFy(meta.data)
  const list = useApi<{ items: CC[] }>(fy ? `${P}/cost-centers?fiscal_year_id=${fy}` : null)
  const [open, setOpen] = React.useState(false)
  const [f, setF] = React.useState({ code: "", label: "" })
  return (
    <AccPage title="Analytique et contrôle de gestion" actions={<>
      <FyPicker meta={meta.data} value={fy} onChange={setFy} />
      {can("accounting.settings") && <Btn onClick={() => setOpen(true)}><IconPlus className="size-4" />Centre de coûts</Btn>}</>}>
      <p className="text-sm text-muted-foreground">Ventilation simple : chaque ligne de charge ou de produit (saisie d&apos;écriture, facture) peut porter un centre de coûts. Le tableau ci-dessous totalise, par centre, les produits, les charges et le résultat des écritures validées. Les budgets, clés de répartition et la classe 9 viendront plus tard.</p>
      <ErrorNote error={list.error} />
      <SimpleTable<CC> rows={list.data?.items ?? null} empty="Aucun centre de coûts." columns={[
        { header: "Code", cell: (c) => <b>{c.code}</b> }, { header: "Libellé", cell: (c) => c.label },
        { header: "Produits", className: "text-right", cell: (c) => <Num>{xof(c.revenue)}</Num> }, { header: "Charges", className: "text-right", cell: (c) => <Num>{xof(c.expenses)}</Num> },
        { header: "Résultat", className: "text-right", cell: (c) => <Num className={`font-semibold ${c.result < 0 ? "text-destructive" : ""}`}>{xof(c.result)}</Num> }]} />
      <Dialog open={open} onOpenChange={setOpen}>
        <DialogContent>
          <DialogHeader><DialogTitle>Nouveau centre de coûts</DialogTitle><DialogDescription>Un code court (lettres, chiffres, tirets) et un libellé.</DialogDescription></DialogHeader>
          <Field label="Code"><Input className="h-9" value={f.code} onChange={(e) => setF({ ...f, code: e.target.value.toUpperCase() })} /></Field>
          <Field label="Libellé"><Input className="h-9" value={f.label} onChange={(e) => setF({ ...f, label: e.target.value })} /></Field>
          <DialogFooter><Button variant="outline" onClick={() => setOpen(false)}>Annuler</Button>
            <Button disabled={f.code.length < 2 || f.label.trim().length < 2} onClick={async () => { try { await call("/cost-centers", "POST", f, "Centre créé"); setOpen(false); setF({ code: "", label: "" }); list.reload(); meta.reload() } catch { /* toast */ } }}>Créer</Button></DialogFooter>
        </DialogContent>
      </Dialog>
    </AccPage>
  )
}
