"use client"

import * as React from "react"
import { IconClockHour4 } from "@tabler/icons-react"
import { toast } from "sonner"

import { ConsoleShell } from "@/components/console-shell"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Card, CardContent } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Alert, AlertDescription, AlertTitle } from "@/components/ui/alert"
import { api } from "@/lib/api"
import { downloadFile } from "@/lib/download"
import { useApi } from "@/lib/auth"

export const nf = new Intl.NumberFormat("fr-FR")
/** Montant entier en FCFA (jamais de décimales), négatif entre parenthèses. */
const sp = (t: string) => t.replace(/[  ]/g, " ")
export const xof = (n: number | null | undefined) => (n == null ? "—" : n < 0 ? `(${sp(nf.format(-n))})` : sp(nf.format(n)))
export const amountText = (n: number | null | undefined) => (n ? nf.format(n) : "")

export type Meta = {
  fiscal_years: { id: number; label: string; start: string; end: string; status: string }[]
  current_fiscal_year_id: number | null
  journals: { id: number; code: string; label: string; kind: string }[]
  treasury: { id: number; label: string; kind: string; account: string; account_id: number }[]
  cost_centers: { id: number; code: string; label: string }[]
  vat_rates: { id: number; country: string | null; label: string; rate: number; is_default: boolean }[]
  tier_kinds: { key: string; label: string; collective: string }[]
  can: { segregation_exempt: boolean }
}
export type Account = { id: number; code: string; label: string; class_no: number; is_header: boolean; is_collective: boolean; is_system: boolean; is_active: boolean }
export type Tier = { id: number; kind: string; kind_label: string; code: string; name: string; collective: string; collective_account_id: number; email: string | null; phone: string | null; address: string | null; tax_id: string | null; payment_terms_days: number; is_active: boolean }

export const P = "/admin/accounting"

export function useMeta() {
  return useApi<Meta>(`${P}/meta`)
}

/** Page de la comptabilité : coquille de la console, permission de lecture. */
export function AccPage({ title, actions, children }: { title: string; actions?: React.ReactNode; children: React.ReactNode }) {
  return (
    <ConsoleShell title={title} permission="accounting.view" actions={actions}>
      {children}
    </ConsoleShell>
  )
}

/** Sous-menu pas encore ouvert : dit clairement ce qui viendra. Aucune donnée simulée. */
export function ComingSoon({ title, intro, items }: { title: string; intro: string; items: string[] }) {
  return (
    <AccPage title={title}>
      <Card>
        <CardContent className="flex flex-col gap-4 py-8">
          <div className="flex items-center gap-3">
            <span className="flex size-12 items-center justify-center rounded-full bg-chart-2/20 text-warning"><IconClockHour4 className="size-6" /></span>
            <div>
              <h2 className="text-lg font-semibold">Bientôt disponible</h2>
              <p className="text-sm text-muted-foreground">{intro}</p>
            </div>
          </div>
          <div>
            <p className="mb-2 text-sm font-medium">Ce qui viendra :</p>
            <ul className="list-disc space-y-1 pl-5 text-sm text-muted-foreground">
              {items.map((i) => <li key={i}>{i}</li>)}
            </ul>
          </div>
          <p className="text-xs text-muted-foreground">Cette page n&apos;affiche aucune donnée : rien n&apos;est simulé tant que la fonction n&apos;existe pas.</p>
        </CardContent>
      </Card>
    </AccPage>
  )
}

/** Appel d'une action : toast de succès/erreur, relance l'erreur. */
export async function call<T = unknown>(path: string, method: string, body?: unknown, success?: string): Promise<T> {
  try {
    const r = await api<T>(`${P}${path}`, { method, body: body ?? (method === "POST" ? {} : undefined) })
    if (success) toast.success(success)
    return r
  } catch (e) {
    toast.error((e as Error).message)
    throw e
  }
}

export async function exportCsv(path: string, name: string) {
  try { await downloadFile(`${P}${path}`, name) } catch (e) { toast.error((e as Error).message) }
}

export function Field({ label, children, className }: { label: string; children: React.ReactNode; className?: string }) {
  return (
    <div className={`grid gap-1.5 ${className ?? ""}`}>
      <Label className="text-xs text-muted-foreground">{label}</Label>
      {children}
    </div>
  )
}

export const selectClass = "h-9 w-full rounded-md border border-input bg-transparent px-2 text-sm shadow-xs outline-none focus-visible:border-ring focus-visible:ring-[3px] focus-visible:ring-ring/50"

export function NativeSelect({ value, onChange, children, className }: { value: string | number; onChange: (v: string) => void; children: React.ReactNode; className?: string }) {
  return <select value={value} onChange={(e) => onChange(e.target.value)} className={`${selectClass} ${className ?? ""}`}>{children}</select>
}

/** Sélecteur d'exercice (le courant par défaut). */
export function FyPicker({ meta, value, onChange }: { meta: Meta | null; value: number | null; onChange: (id: number) => void }) {
  if (!meta) return null
  return (
    <NativeSelect value={value ?? ""} onChange={(v) => onChange(Number(v))} className="w-44">
      {meta.fiscal_years.map((f) => <option key={f.id} value={f.id}>Exercice {f.label}{f.status === "CLOSED" ? " (clos)" : ""}</option>)}
    </NativeSelect>
  )
}

export function useFy(meta: Meta | null): [number | null, (id: number) => void] {
  const [fy, setFy] = React.useState<number | null>(null)
  const effective = fy ?? meta?.current_fiscal_year_id ?? null
  return [effective, setFy]
}

/** Choix d'un compte imputable : saisie du numéro ou du libellé. */
export function AccountPicker({ value, onChange, accounts, placeholder = "Compte", only }: {
  value: number | null; onChange: (id: number | null) => void; accounts: Account[] | null; placeholder?: string; only?: (a: Account) => boolean
}) {
  const list = React.useMemo(() => (accounts ?? []).filter((a) => !a.is_header && a.is_active && (!only || only(a))), [accounts, only])
  const current = list.find((a) => a.id === value)
  const [text, setText] = React.useState("")
  React.useEffect(() => { setText(current ? `${current.code} — ${current.label}` : "") }, [current])
  const id = React.useId()
  return (
    <>
      <Input list={id} value={text} placeholder={placeholder} className="h-9 min-w-44"
        onChange={(e) => {
          setText(e.target.value)
          const code = e.target.value.split(" — ")[0].trim()
          const hit = list.find((a) => a.code === code)
          onChange(hit ? hit.id : null)
        }} />
      <datalist id={id}>{list.map((a) => <option key={a.id} value={`${a.code} — ${a.label}`} />)}</datalist>
    </>
  )
}

export function useAccounts() {
  return useApi<{ items: Account[] }>(`${P}/accounts?postable=true`)
}

export const STATUS: Record<string, { label: string; variant: "default" | "secondary" | "destructive" | "outline" }> = {
  DRAFT: { label: "Brouillon", variant: "outline" }, VALIDATED: { label: "Validée", variant: "secondary" },
  PAID: { label: "Payée", variant: "default" }, CANCELED: { label: "Annulée", variant: "destructive" },
  SENT: { label: "Envoyé", variant: "secondary" }, ACCEPTED: { label: "Accepté", variant: "default" },
  REFUSED: { label: "Refusé", variant: "destructive" }, OPEN: { label: "Ouvert", variant: "default" }, CLOSED: { label: "Clos", variant: "outline" },
}
export function StatusPill({ status, label }: { status: string; label?: string }) {
  const s = STATUS[status] ?? { label: status, variant: "outline" as const }
  return <Badge variant={s.variant}>{label ?? s.label}</Badge>
}

export function ErrorNote({ error }: { error: string | null }) {
  if (!error) return null
  return <Alert variant="destructive"><AlertTitle>Erreur</AlertTitle><AlertDescription>{error}</AlertDescription></Alert>
}

export function Num({ children, className }: { children: React.ReactNode; className?: string }) {
  return <span className={`tabular-nums ${className ?? ""}`}>{children}</span>
}

export function Toolbar({ children }: { children: React.ReactNode }) {
  return <div className="flex flex-wrap items-end gap-3">{children}</div>
}

export function Btn(props: React.ComponentProps<typeof Button>) {
  return <Button size="sm" {...props} />
}

/** Rubrique d'un état financier : libellé à gauche, montant à droite. */
export function StatementRow({ label, amount, strong, indent }: { label: string; amount: number | string; strong?: boolean; indent?: boolean }) {
  return (
    <div className={`flex items-baseline justify-between gap-3 border-b py-1.5 text-sm ${strong ? "bg-muted/50 px-2 font-semibold" : ""} ${indent ? "pl-4" : ""}`}>
      <span>{label}</span>
      <Num className="shrink-0">{typeof amount === "number" ? xof(amount) : amount}</Num>
    </div>
  )
}
