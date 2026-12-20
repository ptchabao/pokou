"use client"

import * as React from "react"
import { toast } from "sonner"

import { Button } from "@/components/ui/button"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { api } from "@/lib/api"
import { useApi, useAuth } from "@/lib/auth"
import { PRIORITY, type Project } from "@/lib/projects"
import { FieldDef, FormFields, toBody, toInput } from "./crud"

export const PROJECT_FIELDS: FieldDef[] = [
  { name: "name", label: "Nom du projet", required: true },
  { name: "code", label: "Code", half: true, placeholder: "Auto (PRJ-2026-001)", hint: "Laisse vide pour un code automatique." },
  { name: "priority", label: "Priorité", type: "select", options: PRIORITY, required: true, half: true },
  { name: "portfolio", label: "Portefeuille", half: true },
  { name: "program", label: "Programme", half: true },
  { name: "category", label: "Catégorie", half: true },
  { name: "manager_id", label: "Responsable (équipe console)", type: "select", lookup: "people", half: true },
  { name: "start_date", label: "Début", type: "date", half: true },
  { name: "end_date", label: "Fin prévue", type: "date", half: true },
  { name: "description", label: "Description", type: "textarea" },
]
const BUDGET_FIELD: FieldDef = { name: "budget_amount", label: "Budget (FCFA)", type: "number", half: true }
export const STUDY_FIELDS: FieldDef[] = [
  { name: "need", label: "Besoin identifié", type: "textarea" },
  { name: "opportunity", label: "Opportunité", type: "textarea" },
  { name: "feasibility", label: "Faisabilité", type: "textarea" },
  { name: "relevance_score", label: "Pertinence (0 à 100)", type: "number", half: true },
]
export const FRAMING_FIELDS: FieldDef[] = [
  { name: "objectives", label: "Objectifs", type: "textarea" },
  { name: "scope", label: "Périmètre", type: "textarea" },
  { name: "expected_results", label: "Résultats attendus", type: "textarea" },
  { name: "beneficiaries", label: "Bénéficiaires", type: "textarea" },
  { name: "constraints", label: "Contraintes", type: "textarea" },
]

/** Dialogue de création (project = null) ou de modification d'un projet. */
export function ProjectDialog({ open, project, fields, title, onClose, onSaved }: {
  open: boolean; project: Project | null; fields?: FieldDef[]; title?: string; onClose: () => void; onSaved: (p: Project) => void
}) {
  const { can } = useAuth()
  const people = useApi<{ items: { id: number; name: string }[] }>(open ? "/admin/projects/people" : null)
  const all = React.useMemo(() => {
    const base = fields ?? [...PROJECT_FIELDS.slice(0, -1), ...(can("projects.finance") ? [BUDGET_FIELD] : []), PROJECT_FIELDS[PROJECT_FIELDS.length - 1]]
    return base
  }, [fields, can])
  const [values, setValues] = React.useState<Record<string, string>>({})
  const [busy, setBusy] = React.useState(false)
  React.useEffect(() => {
    if (!open) return
    const v: Record<string, string> = {}
    for (const f of all) {
      const raw = project ? (project as unknown as Record<string, unknown>)[f.name] : f.name === "priority" ? "normal" : null
      v[f.name] = toInput(f.type, raw)
    }
    setValues(v)
  }, [open, project, all])

  async function save() {
    const missing = all.find((f) => f.required && !(values[f.name] ?? "").trim())
    if (missing) { toast.error(`Renseigne « ${missing.label} »`); return }
    setBusy(true)
    try {
      const body = toBody(all, values)
      if (!project && !body.code) delete body.code
      const saved = project
        ? await api<Project>(`/admin/projects/${project.id}`, { method: "PUT", body })
        : await api<Project>("/admin/projects", { body })
      toast.success(project ? "Projet enregistré" : "Projet créé")
      onSaved(saved)
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  return (
    <Dialog open={open} onOpenChange={(o) => !o && onClose()}>
      <DialogContent className="max-h-[90vh] overflow-y-auto sm:max-w-2xl">
        <DialogHeader>
          <DialogTitle>{title ?? (project ? "Modifier le projet" : "Nouveau projet")}</DialogTitle>
          <DialogDescription>Un projet naît à l&apos;état « idée » ; il suit ensuite son cycle de vie depuis la fiche.</DialogDescription>
        </DialogHeader>
        <div className="grid grid-cols-2 gap-3">
          <FormFields fields={all} values={values} set={(n, v) => setValues((s) => ({ ...s, [n]: v }))}
            choices={(f) => f.lookup === "people" ? (people.data?.items ?? []).map((p) => [String(p.id), p.name]) : f.options ?? []} />
        </div>
        <DialogFooter>
          <Button variant="outline" onClick={onClose}>Annuler</Button>
          <Button disabled={busy} onClick={save}>Enregistrer</Button>
        </DialogFooter>
      </DialogContent>
    </Dialog>
  )
}
