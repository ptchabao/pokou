"use client"

import * as React from "react"
import { IconPlus, IconTrash } from "@tabler/icons-react"

import { AccountPicker, Account, NativeSelect, Num, Tier, xof } from "@/components/accounting/acc"
import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"

export type Line = { account_id: number | null; tier_id: number | null; label: string; debit: string; credit: string; cost_center_id: number | null }
export const emptyLine = (): Line => ({ account_id: null, tier_id: null, label: "", debit: "", credit: "", cost_center_id: null })

const toInt = (v: string) => (v.trim() === "" ? 0 : Number(v.replace(/\s/g, "")))
export const isInt = (v: string) => v.trim() === "" || /^\d+$/.test(v.replace(/\s/g, ""))

/** Totaux et écart d'un jeu de lignes (entiers FCFA). */
export function totals(lines: Line[]) {
  const debit = lines.reduce((s, l) => s + (isInt(l.debit) ? toInt(l.debit) : 0), 0)
  const credit = lines.reduce((s, l) => s + (isInt(l.credit) ? toInt(l.credit) : 0), 0)
  return { debit, credit, gap: debit - credit }
}

/** Lignes de l'API (montants entiers). Lève si une ligne est invalide. */
export function toPayload(lines: Line[]) {
  return lines.filter((l) => l.account_id || l.debit || l.credit).map((l, i) => {
    if (!l.account_id) throw new Error(`Ligne ${i + 1} : choisis un compte`)
    if (!isInt(l.debit) || !isInt(l.credit)) throw new Error(`Ligne ${i + 1} : montants entiers en FCFA (sans décimales)`)
    return { account_id: l.account_id, tier_id: l.tier_id, label: l.label || null, debit: toInt(l.debit), credit: toInt(l.credit), cost_center_id: l.cost_center_id }
  })
}

export function LinesEditor({ lines, setLines, accounts, tiers, costCenters }: {
  lines: Line[]; setLines: (l: Line[]) => void; accounts: Account[] | null; tiers: Tier[] | null
  costCenters?: { id: number; code: string; label: string }[]
}) {
  const t = totals(lines)
  const set = (i: number, patch: Partial<Line>) => setLines(lines.map((l, j) => (j === i ? { ...l, ...patch } : l)))
  return (
    <div className="grid gap-2">
      <div className="hidden grid-cols-[minmax(11rem,2fr)_minmax(9rem,1.4fr)_minmax(8rem,1.4fr)_7rem_7rem_2rem] gap-2 px-1 text-xs text-muted-foreground md:grid">
        <span>Compte</span><span>Tiers</span><span>Libellé</span><span className="text-right">Débit</span><span className="text-right">Crédit</span><span />
      </div>
      {lines.map((l, i) => {
        const acc = accounts?.find((a) => a.id === l.account_id)
        const tierOptions = (tiers ?? []).filter((x) => acc?.is_collective && (x.collective_account_id === acc.id || (acc.code.startsWith("419") && x.kind === "CLIENT") || (acc.code.startsWith("409") && x.kind === "FOURNISSEUR")))
        return (
          <div key={i} className="grid gap-2 rounded-md border p-2 md:grid-cols-[minmax(11rem,2fr)_minmax(9rem,1.4fr)_minmax(8rem,1.4fr)_7rem_7rem_2rem] md:border-0 md:p-0">
            <AccountPicker accounts={accounts} value={l.account_id} onChange={(id) => set(i, { account_id: id, tier_id: null })} />
            {acc?.is_collective ? (
              <NativeSelect value={l.tier_id ?? ""} onChange={(v) => set(i, { tier_id: v ? Number(v) : null })}>
                <option value="">Tiers…</option>
                {tierOptions.map((x) => <option key={x.id} value={x.id}>{x.code} {x.name}</option>)}
              </NativeSelect>
            ) : costCenters && costCenters.length > 0 && acc && acc.class_no >= 6 && acc.class_no <= 7 ? (
              <NativeSelect value={l.cost_center_id ?? ""} onChange={(v) => set(i, { cost_center_id: v ? Number(v) : null })}>
                <option value="">Centre de coûts…</option>
                {costCenters.map((c) => <option key={c.id} value={c.id}>{c.code}</option>)}
              </NativeSelect>
            ) : <span className="hidden md:block" />}
            <Input className="h-9" placeholder="Libellé" value={l.label} onChange={(e) => set(i, { label: e.target.value })} />
            <Input className="h-9 text-right tabular-nums" inputMode="numeric" placeholder="0" value={l.debit}
              onChange={(e) => set(i, { debit: e.target.value, credit: e.target.value ? "" : l.credit })} />
            <Input className="h-9 text-right tabular-nums" inputMode="numeric" placeholder="0" value={l.credit}
              onChange={(e) => set(i, { credit: e.target.value, debit: e.target.value ? "" : l.debit })} />
            <Button type="button" variant="ghost" size="icon" className="size-9" disabled={lines.length <= 2} aria-label="Retirer la ligne"
              onClick={() => setLines(lines.filter((_, j) => j !== i))}><IconTrash className="size-4" /></Button>
          </div>
        )
      })}
      <div className="flex flex-wrap items-center justify-between gap-3">
        <Button type="button" variant="outline" size="sm" onClick={() => setLines([...lines, emptyLine()])}><IconPlus className="size-4" />Ajouter une ligne</Button>
        <div className="flex flex-wrap items-center gap-4 text-sm">
          <span>Débit <Num className="font-semibold">{xof(t.debit)}</Num></span>
          <span>Crédit <Num className="font-semibold">{xof(t.credit)}</Num></span>
          <span className={t.gap === 0 && t.debit > 0 ? "font-semibold text-success" : "font-semibold text-destructive"}>
            {t.gap === 0 && t.debit > 0 ? "Équilibrée" : `Écart ${xof(t.gap)}`}
          </span>
        </div>
      </div>
    </div>
  )
}
