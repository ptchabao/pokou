"use client"

import * as React from "react"
import { IconPlus } from "@tabler/icons-react"

import { AccPage, Account, Btn, ErrorNote, Field, NativeSelect, P, Toolbar, call } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Switch } from "@/components/ui/switch"
import { useApi, useAuth } from "@/lib/auth"

const CLASSES: Record<number, string> = {
  1: "Ressources durables", 2: "Actif immobilisé", 3: "Stocks", 4: "Tiers", 5: "Trésorerie",
  6: "Charges des activités ordinaires", 7: "Produits des activités ordinaires", 8: "Autres charges et autres produits", 9: "Engagements hors bilan et analytique",
}

export default function ChartPage() {
  const { can } = useAuth()
  const [cls, setCls] = React.useState("")
  const list = useApi<{ items: Account[] }>(`${P}/accounts${cls ? `?class_no=${cls}` : ""}`)
  const [adding, setAdding] = React.useState(false)
  const [code, setCode] = React.useState("")
  const [label, setLabel] = React.useState("")
  const [collective, setCollective] = React.useState(false)
  async function create() {
    try { await call("/accounts", "POST", { code, label, is_collective: collective }, "Sous-compte créé"); setAdding(false); setCode(""); setLabel(""); list.reload() } catch { /* toast */ }
  }
  return (
    <AccPage title="Plan comptable" actions={can("accounting.settings") ? <Btn onClick={() => setAdding(true)}><IconPlus className="size-4" />Sous-compte</Btn> : undefined}>
      <p className="text-sm text-muted-foreground">Plan SYSCOHADA révisé : classes 1 à 8 et comptes principaux à 2 et 3 chiffres. Les comptes à 1 ou 2 chiffres regroupent ; on écrit sur les comptes à 3 chiffres ou plus et sur tes sous-comptes. La classe 9 se détaille selon ton organisation.</p>
      <ErrorNote error={list.error} />
      <SimpleTable<Account> rows={list.data?.items ?? null} searchPlaceholder="Numéro ou libellé…"
        toolbar={<Toolbar><NativeSelect value={cls} onChange={setCls} className="w-72"><option value="">Toutes les classes</option>
          {Object.entries(CLASSES).map(([k, v]) => <option key={k} value={k}>Classe {k} — {v}</option>)}</NativeSelect></Toolbar>}
        columns={[
          { header: "Compte", sortValue: (a) => a.code, cell: (a) => <span className={a.is_header ? "font-semibold" : ""} style={{ paddingLeft: Math.max(0, a.code.length - 1) * 10 }}>{a.code}</span> },
          { header: "Libellé", cell: (a) => <span className={a.is_header ? "font-semibold" : ""}>{a.label}</span> },
          { header: "Nature", cell: (a) => (
            <div className="flex flex-wrap gap-1">
              {a.is_header && <Badge variant="outline">Regroupement</Badge>}
              {a.is_collective && <Badge variant="secondary">Collectif de tiers</Badge>}
              {!a.is_system && <Badge>Personnalisé</Badge>}
              {!a.is_active && <Badge variant="destructive">Inactif</Badge>}
            </div>) },
        ]} />
      <Dialog open={adding} onOpenChange={setAdding}>
        <DialogContent>
          <DialogHeader><DialogTitle>Nouveau sous-compte</DialogTitle>
            <DialogDescription>Le numéro commence par un compte existant du plan (ex. 6011 sous 601, 5212 sous 521). Entre 3 et 10 chiffres.</DialogDescription></DialogHeader>
          <Field label="Numéro"><Input value={code} onChange={(e) => setCode(e.target.value.replace(/\D/g, ""))} maxLength={10} className="h-9" /></Field>
          <Field label="Libellé"><Input value={label} onChange={(e) => setLabel(e.target.value)} className="h-9" /></Field>
          <label className="flex items-center gap-2 text-sm"><Switch checked={collective} onCheckedChange={setCollective} />Compte collectif de tiers (chaque ligne exigera un tiers)</label>
          <DialogFooter><Button variant="outline" onClick={() => setAdding(false)}>Annuler</Button>
            <Button disabled={code.length < 3 || label.trim().length < 2} onClick={create}>Créer</Button></DialogFooter>
        </DialogContent>
      </Dialog>
    </AccPage>
  )
}
