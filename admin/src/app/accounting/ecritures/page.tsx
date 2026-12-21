"use client"

import * as React from "react"
import { IconPlus } from "@tabler/icons-react"
import { toast } from "sonner"

import { AccPage, Btn, ErrorNote, Field, NativeSelect, Num, P, StatusPill, Toolbar, call, useAccounts, useMeta, xof, type Account, type Tier } from "@/components/accounting/acc"
import { Line, LinesEditor, emptyLine, toPayload, totals } from "@/components/accounting/lines-editor"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Sheet, SheetContent, SheetDescription, SheetHeader, SheetTitle } from "@/components/ui/sheet"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { ReasonDialog } from "@/components/reason-dialog"
import { useApi, useAuth } from "@/lib/auth"

type Row = { id: number; number: string | null; status: string; date: string; label: string; reference: string | null; journal: string; source: string; total_debit: number; created_by: string | null; created_by_id: number; attachments: number }
type Detail = Row & { journal_id: number; validated_by: string | null; reversed_by_id: number | null; reverses_entry_id: number | null
  lines: { id: number; account: string; account_label: string; tier: string | null; label: string | null; debit: number; credit: number; lettering: string | null; account_id: number; tier_id: number | null; cost_center_id: number | null }[] }
type Paged = { items: Row[]; total: number; page: number; size: number }
type Recurring = { id: number; label: string; journal: string; next_date: string; end_date: string | null; is_active: boolean; amount: number }

const SOURCES: Record<string, string> = { MANUAL: "Saisie", SALE: "Vente", PURCHASE: "Achat", PAYMENT: "Règlement", REVERSAL: "Extourne", DEPRECIATION: "Amortissement", RECURRING: "Récurrente", CLOSING: "Clôture", OPENING: "À-nouveaux" }
const today = () => new Date().toISOString().slice(0, 10)

export default function EntriesPage() {
  const { can, me } = useAuth()
  const meta = useMeta()
  const accounts = useAccounts()
  const tiers = useApi<{ items: Tier[] }>(`${P}/tiers`)
  const [status, setStatus] = React.useState("")
  const [journal, setJournal] = React.useState("")
  const [q, setQ] = React.useState("")
  const [page, setPage] = React.useState(1)
  const params = new URLSearchParams({ page: String(page), size: "20" })
  if (status) params.set("status", status)
  if (journal) params.set("journal_id", journal)
  if (q) params.set("q", q)
  const list = useApi<Paged>(`${P}/entries?${params}`)
  const rec = useApi<{ items: Recurring[] }>(`${P}/recurring`)
  const [open, setOpen] = React.useState<number | null>(null)
  const detail = useApi<Detail>(open ? `${P}/entries/${open}` : null)
  const [form, setForm] = React.useState<{ id?: number; recurring?: boolean } | null>(null)
  const [reverse, setReverse] = React.useState(false)

  // Liens directs : ?nouvelle=1 ouvre la saisie, ?brouillon=ID ouvre la
  // fiche de l'écriture. La fiche, et non le formulaire : elle ne propose
  // « Modifier » que pour un brouillon, alors qu'un lien vers une écriture
  // déjà validée rouvrait la saisie (l'API aurait refusé l'enregistrement).
  React.useEffect(() => {
    const sp = new URLSearchParams(window.location.search)
    if (sp.get("nouvelle")) setForm({})
    else if (sp.get("brouillon")) setOpen(Number(sp.get("brouillon")))
  }, [])
  const refresh = () => { list.reload(); rec.reload(); detail.reload() }
  async function act(path: string, method: string, ok: string, body?: unknown) {
    try { await call(path, method, body, ok); refresh() } catch { /* toast */ }
  }
  const d = detail.data && open ? detail.data : null

  return (
    <AccPage title="Écritures" actions={can("accounting.entry") ? <Btn onClick={() => setForm({})}><IconPlus className="size-4" />Nouvelle écriture</Btn> : undefined}>
      <Tabs defaultValue="entries">
        <TabsList><TabsTrigger value="entries">Écritures</TabsTrigger><TabsTrigger value="recurring">Récurrentes</TabsTrigger></TabsList>
        <TabsContent value="entries" className="grid gap-3">
          <ErrorNote error={list.error} />
          <SimpleTable<Row>
            rows={list.data?.items ?? null} page={page} total={list.data?.total} size={20} onPage={setPage}
            onRowClick={(r) => setOpen(r.id)} empty="Aucune écriture."
            toolbar={<Toolbar>
              <Input className="h-9 w-56" placeholder="Libellé, numéro, référence…" value={q} onChange={(e) => { setQ(e.target.value); setPage(1) }} />
              <NativeSelect value={status} onChange={(v) => { setStatus(v); setPage(1) }} className="w-40"><option value="">Tous statuts</option><option value="DRAFT">Brouillons</option><option value="VALIDATED">Validées</option></NativeSelect>
              <NativeSelect value={journal} onChange={(v) => { setJournal(v); setPage(1) }} className="w-44"><option value="">Tous journaux</option>{meta.data?.journals.map((j) => <option key={j.id} value={j.id}>{j.code} — {j.label}</option>)}</NativeSelect>
            </Toolbar>}
            columns={[
              { header: "Date", cell: (r) => r.date },
              { header: "N°", cell: (r) => r.number ?? <span className="text-muted-foreground">—</span> },
              { header: "Journal", cell: (r) => <Badge variant="outline">{r.journal}</Badge> },
              { header: "Libellé", cell: (r) => <span>{r.label}<span className="ml-2 text-xs text-muted-foreground">{SOURCES[r.source] ?? r.source}</span></span> },
              { header: "Montant", className: "text-right", cell: (r) => <Num>{xof(r.total_debit)}</Num> },
              { header: "Statut", cell: (r) => <StatusPill status={r.status} /> },
            ]} />
        </TabsContent>
        <TabsContent value="recurring" className="grid gap-3">
          <div className="flex items-center justify-between gap-2">
            <p className="text-sm text-muted-foreground">Modèles rejoués chaque mois : ils produisent des brouillons, qui suivent la validation habituelle.</p>
            <div className="flex gap-2">
              {can("accounting.entry") && <Btn variant="outline" onClick={() => act("/recurring/run", "POST", "Brouillons générés")}>Générer les échéances</Btn>}
              {can("accounting.entry") && <Btn onClick={() => setForm({ recurring: true })}><IconPlus className="size-4" />Nouveau modèle</Btn>}
            </div>
          </div>
          <SimpleTable<Recurring> rows={rec.data?.items ?? null} empty="Aucune écriture récurrente." columns={[
            { header: "Libellé", cell: (r) => r.label }, { header: "Journal", cell: (r) => r.journal },
            { header: "Montant", className: "text-right", cell: (r) => <Num>{xof(r.amount)}</Num> },
            { header: "Prochaine échéance", cell: (r) => r.next_date }, { header: "État", cell: (r) => (r.is_active ? "Actif" : "Arrêté") },
            { header: "", cell: (r) => r.is_active && can("accounting.entry") ? <Button size="sm" variant="ghost" onClick={() => act(`/recurring/${r.id}`, "DELETE", "Modèle arrêté")}>Arrêter</Button> : null },
          ]} />
        </TabsContent>
      </Tabs>

      <Sheet open={!!d} onOpenChange={(o) => !o && setOpen(null)}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-2xl">
          {d && (
            <>
              <SheetHeader>
                <SheetTitle>{d.number ?? "Brouillon"} — {d.label}</SheetTitle>
                <SheetDescription>Journal {d.journal} · {d.date} · {SOURCES[d.source] ?? d.source}{d.reference ? ` · réf. ${d.reference}` : ""}</SheetDescription>
              </SheetHeader>
              <div className="grid gap-4 px-4 pb-6 text-sm">
                <div className="flex flex-wrap gap-2"><StatusPill status={d.status} />
                  {d.reversed_by_id && <Badge variant="destructive">Extournée</Badge>}{d.reverses_entry_id && <Badge variant="outline">Extourne</Badge>}</div>
                <div className="overflow-x-auto rounded-md border">
                  <table className="w-full text-sm">
                    <thead className="bg-muted text-left text-xs"><tr><th className="p-2">Compte</th><th className="p-2">Tiers / libellé</th><th className="p-2 text-right">Débit</th><th className="p-2 text-right">Crédit</th><th className="p-2">Lettre</th></tr></thead>
                    <tbody>{d.lines.map((l) => (
                      <tr key={l.id} className="border-t"><td className="p-2"><b>{l.account}</b><div className="text-xs text-muted-foreground">{l.account_label}</div></td>
                        <td className="p-2">{l.tier ?? l.label ?? "—"}</td><td className="p-2 text-right tabular-nums">{l.debit ? xof(l.debit) : ""}</td>
                        <td className="p-2 text-right tabular-nums">{l.credit ? xof(l.credit) : ""}</td><td className="p-2">{l.lettering ?? ""}</td></tr>))}
                    </tbody>
                    <tfoot><tr className="border-t font-semibold"><td className="p-2" colSpan={2}>Total</td><td className="p-2 text-right tabular-nums">{xof(d.total_debit)}</td><td className="p-2 text-right tabular-nums">{xof(d.lines.reduce((s, l) => s + l.credit, 0))}</td><td /></tr></tfoot>
                  </table>
                </div>
                <p className="text-xs text-muted-foreground">Saisie par {d.created_by ?? "—"}{d.validated_by ? ` · validée par ${d.validated_by}` : ""}</p>
                <div className="flex flex-wrap gap-2">
                  {d.status === "DRAFT" && d.source === "MANUAL" && can("accounting.entry") && <Btn variant="outline" onClick={() => setForm({ id: d.id })}>Modifier</Btn>}
                  {d.status === "DRAFT" && can("accounting.entry") && <Btn variant="outline" onClick={() => act(`/entries/${d.id}`, "DELETE", "Brouillon supprimé").then(() => setOpen(null))}>Supprimer</Btn>}
                  {d.status === "DRAFT" && can("accounting.validate") && (
                    d.created_by_id === me?.id && me?.role !== "SUPER_ADMIN"
                      ? <span className="text-xs text-muted-foreground">Tu as saisi cette écriture : un autre valideur doit la valider (séparation des responsabilités).</span>
                      : <Btn onClick={() => act(`/entries/${d.id}/validate`, "POST", "Écriture validée")}>Valider</Btn>)}
                  {d.status === "VALIDATED" && !d.reversed_by_id && d.source === "MANUAL" && can("accounting.validate") && <Btn variant="destructive" onClick={() => setReverse(true)}>Extourner</Btn>}
                </div>
                {d.status === "VALIDATED" && <p className="text-xs text-muted-foreground">Écriture validée : immuable. Une erreur se corrige par extourne puis nouvelle saisie.</p>}
              </div>
            </>
          )}
        </SheetContent>
      </Sheet>

      <ReasonDialog open={reverse} onOpenChange={setReverse} title="Extourner cette écriture ?" confirm="Extourner" destructive
        description="Une écriture inverse, validée et numérotée, annule l'originale (qui reste au journal)."
        onConfirm={async (reason) => { await call(`/entries/${open}/reverse`, "POST", { reason }, "Écriture extournée"); refresh() }} />

      {form && <EntryForm key={`${form.id ?? "new"}${form.recurring ? "r" : ""}`} meta={meta.data} accounts={accounts.data?.items ?? null} tiers={tiers.data?.items ?? null} editId={form.id} recurring={form.recurring}
        onClose={() => setForm(null)} onSaved={() => { setForm(null); refresh() }} />}
    </AccPage>
  )
}

function EntryForm({ meta, accounts, tiers, editId, recurring, onClose, onSaved }: {
  meta: ReturnType<typeof useMeta>["data"]; accounts: Account[] | null
  tiers: Tier[] | null; editId?: number; recurring?: boolean; onClose: () => void; onSaved: () => void
}) {
  const existing = useApi<Detail>(editId ? `${P}/entries/${editId}` : null)
  const [journalId, setJournalId] = React.useState("")
  const [date, setDate] = React.useState(today())
  const [label, setLabel] = React.useState("")
  const [reference, setReference] = React.useState("")
  const [day, setDay] = React.useState("1")
  const [lines, setLines] = React.useState<Line[]>([emptyLine(), emptyLine()])
  const [busy, setBusy] = React.useState(false)
  React.useEffect(() => {
    const e = existing.data
    if (!e) return
    setJournalId(String(e.journal_id)); setDate(e.date); setLabel(e.label); setReference(e.reference ?? "")
    setLines(e.lines.map((l) => ({ account_id: l.account_id, tier_id: l.tier_id, label: l.label ?? "", debit: l.debit ? String(l.debit) : "", credit: l.credit ? String(l.credit) : "", cost_center_id: l.cost_center_id })))
  }, [existing.data])
  React.useEffect(() => { if (!journalId && meta) setJournalId(String(meta.journals.find((j) => j.code === "OD")?.id ?? "")) }, [meta, journalId])
  const t = totals(lines)
  async function save() {
    let payload
    try { payload = toPayload(lines) } catch (e) { toast.error((e as Error).message); return }
    setBusy(true)
    try {
      if (recurring) await call("/recurring", "POST", { label, journal_id: Number(journalId), day_of_month: Number(day), next_date: date, lines: payload }, "Modèle enregistré")
      else {
        const body = { journal_id: Number(journalId), entry_date: date, label, reference: reference || null, lines: payload }
        if (editId) await call(`/entries/${editId}`, "PUT", body, "Brouillon enregistré")
        else await call("/entries", "POST", body, "Brouillon enregistré")
      }
      onSaved()
    } catch { /* toast */ } finally { setBusy(false) }
  }
  return (
    <Dialog open onOpenChange={(o) => !o && onClose()}>
      <DialogContent className="max-h-[92vh] overflow-y-auto sm:max-w-5xl">
        <DialogHeader>
          <DialogTitle>{recurring ? "Écriture récurrente" : editId ? "Modifier le brouillon" : "Nouvelle écriture"}</DialogTitle>
          <DialogDescription>Partie double : le total des débits doit égaler le total des crédits, sinon l&apos;écriture est refusée. Montants entiers en FCFA.</DialogDescription>
        </DialogHeader>
        <div className="grid gap-3 sm:grid-cols-5">
          <Field label="Journal"><NativeSelect value={journalId} onChange={setJournalId}>{meta?.journals.map((j) => <option key={j.id} value={j.id}>{j.code} — {j.label}</option>)}</NativeSelect></Field>
          <Field label={recurring ? "Première échéance" : "Date"}><Input type="date" className="h-9" value={date} onChange={(e) => setDate(e.target.value)} /></Field>
          <Field label="Libellé" className="sm:col-span-2"><Input className="h-9" value={label} onChange={(e) => setLabel(e.target.value)} placeholder="Ex. Loyer du mois" /></Field>
          {!recurring && <Field label="Référence (pièce)"><Input className="h-9" value={reference} onChange={(e) => setReference(e.target.value)} /></Field>}
          {recurring && <Field label="Jour du mois (1-28)"><Input className="h-9" inputMode="numeric" value={day} onChange={(e) => setDay(e.target.value)} /></Field>}
        </div>
        <LinesEditor lines={lines} setLines={setLines} accounts={accounts} tiers={tiers} costCenters={meta?.cost_centers} />
        <DialogFooter>
          <Button variant="outline" onClick={onClose}>Annuler</Button>
          <Button disabled={busy || label.trim().length < 2 || t.gap !== 0 || t.debit === 0} onClick={save}>Enregistrer en brouillon</Button>
        </DialogFooter>
      </DialogContent>
    </Dialog>
  )
}
