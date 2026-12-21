"use client"

import * as React from "react"

import { AccPage, Btn, ErrorNote, FyPicker, NativeSelect, Num, P, Tier, Toolbar, exportCsv, useAccounts, useFy, useMeta, xof, AccountPicker } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { useApi } from "@/lib/auth"

type J = { rows: { id: number; number: string; date: string; label: string; debit: number; credit: number; source: string }[]; total_debit: number; total_credit: number }
type G = { rows: { line_id: number; date: string; number: string; journal: string; account: string; tier: string | null; label: string; debit: number; credit: number; balance: number; lettering: string | null }[]; total_debit: number; total_credit: number; balance: number }

export default function JournalsPage() {
  const meta = useMeta()
  const [fy, setFy] = useFy(meta.data)
  const accounts = useAccounts()
  const tiers = useApi<{ items: Tier[] }>(`${P}/tiers`)
  const [journal, setJournal] = React.useState("")
  const jid = journal || String(meta.data?.journals[0]?.id ?? "")
  const jl = useApi<J>(jid && fy ? `${P}/journals/${jid}/listing?fiscal_year_id=${fy}` : null)
  const [acc, setAcc] = React.useState<number | null>(null)
  const [tier, setTier] = React.useState("")
  const gl = useApi<G>(fy && (acc || tier) ? `${P}/ledger?fiscal_year_id=${fy}${acc ? `&account_id=${acc}` : ""}${tier ? `&tier_id=${tier}` : ""}` : null)
  return (
    <AccPage title="Journaux et grand livre" actions={<FyPicker meta={meta.data} value={fy} onChange={setFy} />}>
      <Tabs defaultValue="journal">
        <TabsList><TabsTrigger value="journal">Journaux</TabsTrigger><TabsTrigger value="ledger">Grand livre</TabsTrigger></TabsList>
        <TabsContent value="journal" className="grid gap-3">
          <Toolbar><NativeSelect value={jid} onChange={setJournal} className="w-64">{meta.data?.journals.map((j) => <option key={j.id} value={j.id}>{j.code} — {j.label}</option>)}</NativeSelect></Toolbar>
          <ErrorNote error={jl.error} />
          <SimpleTable rows={jl.data?.rows ?? null} empty="Aucune écriture validée dans ce journal." columns={[
            { header: "N°", cell: (r) => r.number }, { header: "Date", cell: (r) => r.date }, { header: "Libellé", cell: (r) => r.label },
            { header: "Débit", className: "text-right", cell: (r) => <Num>{xof(r.debit)}</Num> }, { header: "Crédit", className: "text-right", cell: (r) => <Num>{xof(r.credit)}</Num> }]} />
          {jl.data && <p className="text-sm font-semibold">Totaux du journal : débit <Num>{xof(jl.data.total_debit)}</Num> · crédit <Num>{xof(jl.data.total_credit)}</Num></p>}
        </TabsContent>
        <TabsContent value="ledger" className="grid gap-3">
          <Toolbar>
            <div className="w-72"><AccountPicker accounts={accounts.data?.items ?? null} value={acc} onChange={setAcc} placeholder="Compte (numéro ou libellé)" /></div>
            <NativeSelect value={tier} onChange={setTier} className="w-64"><option value="">Tous les tiers</option>{tiers.data?.items.map((t) => <option key={t.id} value={t.id}>{t.code} — {t.name}</option>)}</NativeSelect>
            {(acc || tier) && <Btn variant="outline" onClick={() => exportCsv(`/ledger?fiscal_year_id=${fy}${acc ? `&account_id=${acc}` : ""}${tier ? `&tier_id=${tier}` : ""}&format=csv`, "grand-livre.csv")}>Exporter (CSV)</Btn>}
          </Toolbar>
          {acc || tier ? (
            <>
              <ErrorNote error={gl.error} />
              <SimpleTable rows={gl.data?.rows ?? null} empty="Aucun mouvement." columns={[
                { header: "Date", cell: (r) => r.date }, { header: "Pièce", cell: (r) => r.number }, { header: "Libellé", cell: (r) => <span>{r.label}{r.tier ? <span className="ml-2 text-xs text-muted-foreground">{r.tier}</span> : null}</span> },
                { header: "Débit", className: "text-right", cell: (r) => <Num>{r.debit ? xof(r.debit) : ""}</Num> }, { header: "Crédit", className: "text-right", cell: (r) => <Num>{r.credit ? xof(r.credit) : ""}</Num> },
                { header: "Solde", className: "text-right", cell: (r) => <Num className="font-medium">{xof(r.balance)}</Num> }, { header: "Lettre", cell: (r) => r.lettering ?? "" }]} />
              {gl.data && <p className="text-sm font-semibold">Total : débit <Num>{xof(gl.data.total_debit)}</Num> · crédit <Num>{xof(gl.data.total_credit)}</Num> · solde <Num>{xof(gl.data.balance)}</Num></p>}
            </>
          ) : <p className="py-8 text-center text-sm text-muted-foreground">Choisis un compte ou un tiers pour afficher son grand livre.</p>}
        </TabsContent>
      </Tabs>
    </AccPage>
  )
}
