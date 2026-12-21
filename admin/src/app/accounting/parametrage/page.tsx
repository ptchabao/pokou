"use client"

import * as React from "react"

import { AccPage, Btn, ErrorNote, Field, P, StatusPill, call, useMeta } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { useApi, useAuth } from "@/lib/auth"

type FY = { id: number; label: string; start: string; end: string; status: string; result: number | null; periods: { id: number; label: string; start: string; end: string; locked: boolean }[] }
type Vat = { id: number; country: string | null; label: string; rate: number; is_default: boolean; is_active: boolean }

const SETTING_LABELS: Record<string, string> = {
  vat_collected_account: "TVA collectée (ventes)", vat_deductible_account: "TVA récupérable sur achats",
  vat_deductible_assets_account: "TVA récupérable sur immobilisations", advance_received_account: "Avances et acomptes reçus des clients",
  advance_paid_account: "Avances et acomptes versés aux fournisseurs", transfer_account: "Virements internes",
}

export default function SettingsPage() {
  const { can } = useAuth()
  const meta = useMeta()
  const fys = useApi<{ items: FY[] }>(`${P}/fiscal-years`)
  const vat = useApi<{ items: Vat[] }>(`${P}/vat-rates`)
  const settings = useApi<Record<string, string>>(`${P}/settings`)
  const [fy, setFy] = React.useState({ start: "", end: "", label: "" })
  const [v, setV] = React.useState({ country: "", label: "", rate: "18" })
  const [edit, setEdit] = React.useState<Record<string, string>>({})
  const canSet = can("accounting.settings")
  async function run(fn: () => Promise<unknown>) { try { await fn(); fys.reload(); vat.reload(); settings.reload(); meta.reload() } catch { /* toast */ } }
  return (
    <AccPage title="Paramétrage comptable">
      <Tabs defaultValue="fy">
        <TabsList><TabsTrigger value="fy">Exercices et périodes</TabsTrigger><TabsTrigger value="journals">Journaux et numérotation</TabsTrigger>
          <TabsTrigger value="vat">TVA</TabsTrigger><TabsTrigger value="accounts">Comptes par défaut</TabsTrigger></TabsList>
        <TabsContent value="fy" className="grid gap-4">
          <ErrorNote error={fys.error} />
          {canSet && (
            <Card><CardHeader><CardTitle>Nouvel exercice</CardTitle><CardDescription>Douze mois en général ; les périodes mensuelles sont créées automatiquement.</CardDescription></CardHeader>
              <CardContent className="flex flex-wrap items-end gap-3">
                <Field label="Ouverture"><Input type="date" className="h-9" value={fy.start} onChange={(e) => setFy({ ...fy, start: e.target.value })} /></Field>
                <Field label="Clôture"><Input type="date" className="h-9" value={fy.end} onChange={(e) => setFy({ ...fy, end: e.target.value })} /></Field>
                <Field label="Libellé (facultatif)"><Input className="h-9" value={fy.label} onChange={(e) => setFy({ ...fy, label: e.target.value })} /></Field>
                <Btn disabled={!fy.start || !fy.end} onClick={() => run(() => call("/fiscal-years", "POST", { start: fy.start, end: fy.end, label: fy.label || null }, "Exercice créé"))}>Créer</Btn>
              </CardContent></Card>
          )}
          {fys.data?.items.map((f) => (
            <Card key={f.id}>
              <CardHeader><CardTitle className="flex items-center gap-2">Exercice {f.label} <StatusPill status={f.status} /></CardTitle>
                <CardDescription>Du {f.start} au {f.end}. Une période verrouillée refuse toute écriture ; un exercice clos verrouille toutes ses périodes.</CardDescription></CardHeader>
              <CardContent className="grid grid-cols-2 gap-2 sm:grid-cols-4 xl:grid-cols-6">
                {f.periods.map((p) => (
                  <div key={p.id} className="flex flex-col gap-1 rounded-md border p-2 text-sm">
                    <span className="font-medium">{p.label}</span>
                    <Badge variant={p.locked ? "outline" : "secondary"} className="w-fit">{p.locked ? "Verrouillée" : "Ouverte"}</Badge>
                    {can("accounting.close") && f.status === "OPEN" && (
                      <Btn variant="ghost" className="h-7 justify-start px-0 text-xs" onClick={() => run(() => call(`/periods/${p.id}/${p.locked ? "unlock" : "lock"}`, "POST", undefined, p.locked ? "Période déverrouillée" : "Période verrouillée"))}>
                        {p.locked ? "Déverrouiller" : "Verrouiller"}</Btn>)}
                  </div>))}
              </CardContent>
            </Card>))}
        </TabsContent>
        <TabsContent value="journals" className="grid gap-3">
          <p className="text-sm text-muted-foreground">Chaque journal a, par exercice, sa propre séquence de numéros : le numéro n&apos;est attribué qu&apos;à la validation, dans la même transaction, donc sans trou. Devise de tenue : XOF (franc CFA, 0 décimale).</p>
          <SimpleTable rows={meta.data?.journals ?? null} searchable={false} columns={[
            { header: "Code", cell: (j) => <b>{j.code}</b> }, { header: "Libellé", cell: (j) => j.label },
            { header: "Numérotation", cell: (j) => <span className="font-mono text-xs">{j.code}-AAAA-000001</span> }]} />
        </TabsContent>
        <TabsContent value="vat" className="grid gap-3">
          {canSet && (
            <Card><CardContent className="flex flex-wrap items-end gap-3 pt-6">
              <Field label="Pays (code, vide = tous)"><Input className="h-9 w-28" maxLength={2} value={v.country} onChange={(e) => setV({ ...v, country: e.target.value.toUpperCase() })} /></Field>
              <Field label="Libellé"><Input className="h-9" value={v.label} onChange={(e) => setV({ ...v, label: e.target.value })} /></Field>
              <Field label="Taux (%)"><Input className="h-9 w-24" inputMode="decimal" value={v.rate} onChange={(e) => setV({ ...v, rate: e.target.value.replace(",", ".") })} /></Field>
              <Btn disabled={v.label.trim().length < 2 || !v.rate} onClick={() => run(() => call("/vat-rates", "POST", { country: v.country || null, label: v.label, rate: v.rate, is_default: false }, "Taux ajouté"))}>Ajouter</Btn>
            </CardContent></Card>)}
          <SimpleTable<Vat> rows={vat.data?.items.filter((x) => x.is_active) ?? null} searchable={false} columns={[
            { header: "Pays", cell: (r) => r.country ?? "Tous" }, { header: "Libellé", cell: (r) => r.label },
            { header: "Taux", cell: (r) => `${r.rate} %` }, { header: "Défaut", cell: (r) => (r.is_default ? "Oui" : "") },
            { header: "", cell: (r) => canSet && !r.is_default ? <Btn variant="ghost" onClick={() => run(() => call(`/vat-rates/${r.id}`, "DELETE", undefined, "Taux retiré"))}>Retirer</Btn> : null }]} />
        </TabsContent>
        <TabsContent value="accounts" className="grid gap-3">
          <p className="text-sm text-muted-foreground">Comptes utilisés par les écritures générées automatiquement (factures, règlements).</p>
          <Card><CardContent className="grid gap-3 pt-6 sm:grid-cols-2">
            {Object.entries(SETTING_LABELS).map(([k, label]) => (
              <Field key={k} label={label}>
                <div className="flex gap-2">
                  <Input className="h-9 w-32 font-mono" disabled={!canSet} value={edit[k] ?? settings.data?.[k] ?? ""} onChange={(e) => setEdit({ ...edit, [k]: e.target.value.replace(/\D/g, "") })} />
                  {canSet && edit[k] != null && edit[k] !== settings.data?.[k] && <Btn onClick={() => run(async () => { await call("/settings", "PUT", { [k]: edit[k] }, "Réglage enregistré"); setEdit({ ...edit, [k]: undefined as unknown as string }) })}>Enregistrer</Btn>}
                </div>
              </Field>))}
          </CardContent></Card>
        </TabsContent>
      </Tabs>
    </AccPage>
  )
}

