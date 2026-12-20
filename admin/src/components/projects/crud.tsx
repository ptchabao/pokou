"use client"

import * as React from "react"
import { IconPlus, IconTrash } from "@tabler/icons-react"
import { toast } from "sonner"

import { Column, SimpleTable } from "@/components/simple-table"
import { Button } from "@/components/ui/button"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select"
import { Textarea } from "@/components/ui/textarea"
import { api } from "@/lib/api"
import { useApi } from "@/lib/auth"
import type { Opt } from "@/lib/projects"

export type FieldDef = {
  name: string
  label: string
  type?: "text" | "textarea" | "number" | "date" | "datetime" | "select"
  options?: Opt[]
  /** Nom d'une liste de choix passée dans `lookups` (ex. les éléments de WBS). */
  lookup?: string
  required?: boolean
  half?: boolean
  hint?: string
  placeholder?: string
}

type Row = Record<string, unknown> & { id: number }
const NONE = "__none__"

export const toInput = (type: string | undefined, v: unknown): string => {
  if (v == null) return ""
  if (type === "datetime") {
    const d = new Date(String(v).endsWith("Z") ? String(v) : String(v) + "Z")
    const p = (n: number) => String(n).padStart(2, "0")
    return `${d.getFullYear()}-${p(d.getMonth() + 1)}-${p(d.getDate())}T${p(d.getHours())}:${p(d.getMinutes())}`
  }
  if (type === "date") return String(v).slice(0, 10)
  return String(v)
}

export function toBody(fields: FieldDef[], draft: Record<string, string>) {
  const body: Record<string, unknown> = {}
  for (const f of fields) {
    const v = draft[f.name] ?? ""
    if (v === "" || v === NONE) { body[f.name] = null; continue }
    if (f.type === "number") body[f.name] = Number(v)
    else if (f.type === "select" && f.lookup) body[f.name] = Number(v)
    else if (f.type === "datetime") body[f.name] = new Date(v).toISOString()
    else body[f.name] = v
  }
  return body
}

/** Les champs d'un formulaire (grille à deux colonnes). */
export function FormFields({ fields, values, set, choices }: {
  fields: FieldDef[]; values: Record<string, string>; set: (name: string, v: string) => void; choices: (f: FieldDef) => Opt[]
}) {
  return (
    <>
              {fields.map((f) => (
                <div key={f.name} className={`grid content-start gap-1.5 ${f.half ? "col-span-1" : "col-span-2"}`}>
                  <Label htmlFor={`f-${f.name}`}>{f.label}{f.required ? " *" : ""}</Label>
                  {f.type === "textarea" ? (
                    <Textarea id={`f-${f.name}`} rows={3} value={values[f.name]} onChange={(e) => set(f.name, e.target.value)} />
                  ) : f.type === "select" ? (
                    <Select value={values[f.name] || NONE} onValueChange={(v) => set(f.name, v === NONE ? "" : v)}>
                      <SelectTrigger id={`f-${f.name}`} className="w-full"><SelectValue /></SelectTrigger>
                      <SelectContent>
                        {!f.required && <SelectItem value={NONE}>—</SelectItem>}
                        {choices(f).map(([v, l]) => <SelectItem key={v} value={v}>{l}</SelectItem>)}
                      </SelectContent>
                    </Select>
                  ) : (
                    <Input id={`f-${f.name}`} placeholder={f.placeholder}
                      type={f.type === "number" ? "number" : f.type === "date" ? "date" : f.type === "datetime" ? "datetime-local" : "text"}
                      value={values[f.name]} onChange={(e) => set(f.name, e.target.value)} />
                  )}
                  {f.hint && <p className="text-xs text-muted-foreground">{f.hint}</p>}
                </div>
              ))}
    </>
  )
}

/** Liste + dialogue de création/modification d'un type d'objet d'un projet
 *  (`/admin/projects/{id}/{resource}`). */
export function CrudSection<T extends Row>({
  projectId, resource, columns, fields, canManage, noun, defaults, lookups, toolbarExtra, query, rowActions,
  onChange, empty, title, description, illustration, dialogExtra, transform,
}: {
  projectId: number
  resource: string
  columns: Column<T>[]
  fields: FieldDef[]
  canManage: boolean
  noun: string
  defaults?: Record<string, string>
  lookups?: Record<string, Opt[]>
  toolbarExtra?: React.ReactNode
  /** Filtres envoyés à l'API (« status=open »). */
  query?: string
  rowActions?: (row: T, reload: () => void) => React.ReactNode
  onChange?: () => void
  empty?: string
  title?: string
  description?: string
  illustration?: string
  dialogExtra?: (row: T | null) => React.ReactNode
  /** Filtre ou réordonne les lignes reçues (ex. mise en arbre). */
  transform?: (rows: T[]) => T[]
}) {
  const list = useApi<{ items: T[] }>(`/admin/projects/${projectId}/${resource}${query ? "?" + query : ""}`)
  const [draft, setDraft] = React.useState<{ id: number | null; row: T | null; values: Record<string, string> } | null>(null)
  const [busy, setBusy] = React.useState(false)
  const people = useApi<{ items: { id: number; name: string }[] }>(
    fields.some((f) => f.lookup === "people") ? "/admin/projects/people" : null,
  )
  const choices = (f: FieldDef): Opt[] => {
    if (f.lookup === "people") return (people.data?.items ?? []).map((p) => [String(p.id), p.name])
    if (f.lookup) return lookups?.[f.lookup] ?? []
    return f.options ?? []
  }
  const reload = () => { list.reload(); onChange?.() }
  const set = (name: string, v: string) => setDraft((d) => (d ? { ...d, values: { ...d.values, [name]: v } } : d))

  function open(row: T | null) {
    const values: Record<string, string> = {}
    for (const f of fields) values[f.name] = row ? toInput(f.type, row[f.name]) : defaults?.[f.name] ?? ""
    setDraft({ id: row?.id ?? null, row, values })
  }

  async function save() {
    if (!draft) return
    const missing = fields.find((f) => f.required && !(draft.values[f.name] ?? "").trim())
    if (missing) { toast.error(`Renseigne « ${missing.label} »`); return }
    setBusy(true)
    try {
      const body = toBody(fields, draft.values)
      if (draft.id === null) await api(`/admin/projects/${projectId}/${resource}`, { body })
      else await api(`/admin/projects/${projectId}/${resource}/${draft.id}`, { method: "PUT", body })
      toast.success(draft.id === null ? `${noun} créé` : `${noun} enregistré`)
      setDraft(null)
      reload()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  async function remove(row: T) {
    if (!confirm(`Supprimer cet élément (${noun}) ?`)) return
    try {
      await api(`/admin/projects/${projectId}/${resource}/${row.id}`, { method: "DELETE" })
      toast.success("Supprimé")
      reload()
    } catch (e) { toast.error((e as Error).message) }
  }

  const rows = list.data ? (transform ? transform(list.data.items) : list.data.items) : null
  const cols: Column<T>[] = [
    ...columns,
    ...(canManage || rowActions ? [{
      header: "", className: "text-right whitespace-nowrap",
      cell: (r: T) => (
        <div className="flex justify-end gap-1" onClick={(e) => e.stopPropagation()}>
          {rowActions?.(r, reload)}
          {canManage && <Button size="icon" variant="ghost" aria-label="Supprimer" onClick={() => remove(r)}><IconTrash /></Button>}
        </div>
      ),
    }] : []),
  ]

  return (
    <section className="flex flex-col gap-3">
      {(title || canManage) && (
        <div className="flex flex-wrap items-end justify-between gap-2">
          <div>
            {title && <h2 className="text-base font-semibold">{title}</h2>}
            {description && <p className="text-sm text-muted-foreground">{description}</p>}
          </div>
          {canManage && <Button size="sm" onClick={() => open(null)}><IconPlus />Ajouter</Button>}
        </div>
      )}
      {list.error && <p className="text-sm text-destructive">{list.error}</p>}
      <SimpleTable rows={rows} columns={cols} empty={empty ?? "Rien pour l'instant."} illustration={illustration}
        onRowClick={canManage ? open : undefined} toolbar={toolbarExtra} />
      <Dialog open={draft !== null} onOpenChange={(o) => !o && setDraft(null)}>
        <DialogContent className="max-h-[90vh] overflow-y-auto sm:max-w-xl">
          <DialogHeader>
            <DialogTitle>{draft?.id === null ? `Nouveau : ${noun}` : `Modifier : ${noun}`}</DialogTitle>
            <DialogDescription>Les champs marqués d&apos;une étoile sont obligatoires.</DialogDescription>
          </DialogHeader>
          {draft && (
            <div className="grid grid-cols-2 gap-3">
              <FormFields fields={fields} values={draft.values} set={set} choices={choices} />
              {dialogExtra && <div className="col-span-2">{dialogExtra(draft.row)}</div>}
            </div>
          )}
          <DialogFooter>
            <Button variant="outline" onClick={() => setDraft(null)}>Annuler</Button>
            <Button disabled={busy} onClick={save}>Enregistrer</Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>
    </section>
  )
}
