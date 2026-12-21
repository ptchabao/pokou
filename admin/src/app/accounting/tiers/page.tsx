"use client"

import * as React from "react"
import { IconPlus } from "@tabler/icons-react"

import { AccPage, Btn, ErrorNote, Field, NativeSelect, P, Tier, Toolbar, call, useMeta } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { useApi, useAuth } from "@/lib/auth"

export default function TiersPage() {
  const { can } = useAuth()
  const meta = useMeta()
  const [kind, setKind] = React.useState("")
  const list = useApi<{ items: Tier[] }>(`${P}/tiers${kind ? `?kind=${kind}` : ""}`)
  const [open, setOpen] = React.useState(false)
  const [f, setF] = React.useState({ kind: "CLIENT", name: "", email: "", phone: "", tax_id: "", address: "", terms: "30" })
  const collective = meta.data?.tier_kinds.find((k) => k.key === f.kind)?.collective
  async function create() {
    try {
      await call("/tiers", "POST", { kind: f.kind, name: f.name, email: f.email || null, phone: f.phone || null, tax_id: f.tax_id || null, address: f.address || null, payment_terms_days: Number(f.terms) }, "Tiers créé")
      setOpen(false); setF({ ...f, name: "", email: "", phone: "", tax_id: "", address: "" }); list.reload()
    } catch { /* toast */ }
  }
  return (
    <AccPage title="Tiers" actions={can("accounting.settings") ? <Btn onClick={() => setOpen(true)}><IconPlus className="size-4" />Nouveau tiers</Btn> : undefined}>
      <p className="text-sm text-muted-foreground">Chaque tiers est rattaché à un compte collectif (clients 411, fournisseurs 401, salariés 422…) et reçoit son compte auxiliaire.</p>
      <ErrorNote error={list.error} />
      <SimpleTable<Tier> rows={list.data?.items ?? null} empty="Aucun tiers." searchPlaceholder="Nom ou compte auxiliaire…"
        toolbar={<Toolbar><NativeSelect value={kind} onChange={setKind} className="w-48"><option value="">Tous les types</option>
          {meta.data?.tier_kinds.map((k) => <option key={k.key} value={k.key}>{k.label}</option>)}</NativeSelect></Toolbar>}
        columns={[
          { header: "Compte auxiliaire", sortValue: (t) => t.code, cell: (t) => <span className="font-mono">{t.code}</span> },
          { header: "Nom", sortValue: (t) => t.name, cell: (t) => t.name },
          { header: "Type", cell: (t) => <Badge variant="outline">{t.kind_label}</Badge> },
          { header: "Collectif", cell: (t) => t.collective },
          { header: "Contact", cell: (t) => [t.email, t.phone].filter(Boolean).join(" · ") || "—" },
          { header: "Délai", cell: (t) => `${t.payment_terms_days} j` },
        ]} />
      <Dialog open={open} onOpenChange={setOpen}>
        <DialogContent>
          <DialogHeader><DialogTitle>Nouveau tiers</DialogTitle>
            <DialogDescription>Compte collectif : {collective ?? "…"} — le compte auxiliaire est généré à la création.</DialogDescription></DialogHeader>
          <Field label="Type"><NativeSelect value={f.kind} onChange={(v) => setF({ ...f, kind: v })}>{meta.data?.tier_kinds.map((k) => <option key={k.key} value={k.key}>{k.label}</option>)}</NativeSelect></Field>
          <Field label="Nom"><Input className="h-9" value={f.name} onChange={(e) => setF({ ...f, name: e.target.value })} /></Field>
          <div className="grid grid-cols-2 gap-3">
            <Field label="E-mail"><Input className="h-9" value={f.email} onChange={(e) => setF({ ...f, email: e.target.value })} /></Field>
            <Field label="Téléphone"><Input className="h-9" value={f.phone} onChange={(e) => setF({ ...f, phone: e.target.value })} /></Field>
            <Field label="N° d'identification fiscale"><Input className="h-9" value={f.tax_id} onChange={(e) => setF({ ...f, tax_id: e.target.value })} /></Field>
            <Field label="Délai de paiement (jours)"><Input className="h-9" inputMode="numeric" value={f.terms} onChange={(e) => setF({ ...f, terms: e.target.value.replace(/\D/g, "") })} /></Field>
          </div>
          <Field label="Adresse"><Input className="h-9" value={f.address} onChange={(e) => setF({ ...f, address: e.target.value })} /></Field>
          <DialogFooter><Button variant="outline" onClick={() => setOpen(false)}>Annuler</Button><Button disabled={f.name.trim().length < 2} onClick={create}>Créer</Button></DialogFooter>
        </DialogContent>
      </Dialog>
    </AccPage>
  )
}
