"use client"

import * as React from "react"
import { toast } from "sonner"

import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { api } from "@/lib/api"
import { useApi } from "@/lib/auth"
import { STATUS, day, label, money, type Project } from "@/lib/projects"
import { FieldDef, FormFields, toBody, toInput } from "./crud"
import type { SectionProps } from "./sections"

/** Boutons du cycle de vie : idée → étude → cadrage → planifié → en cours. */
export function Lifecycle({ project, canManage, reload }: SectionProps & { reload: () => void }) {
  const detail = useApi<Project>(`/admin/projects/${project.id}`)
  const allowed = detail.data?.allowed_transitions ?? []
  async function go(status: string) {
    try {
      await api(`/admin/projects/${project.id}/transition`, { body: { status } })
      toast.success(`Projet : ${label(STATUS, status).toLowerCase()}`)
      detail.reload(); reload()
    } catch (e) { toast.error((e as Error).message) }
  }
  const steps = ["idea", "study", "framing", "planned", "running", "closed"]
  const index = steps.indexOf(project.status)
  return (
    <div className="flex flex-col gap-3 rounded-lg border bg-card p-4">
      <div className="flex flex-wrap items-center gap-1.5 text-sm">
        {STATUS.map(([k, l], i) => (
          <React.Fragment key={k}>
            {i > 0 && <span className="text-muted-foreground">›</span>}
            <Badge variant={k === project.status ? "default" : "outline"} className={steps.indexOf(k) !== -1 && steps.indexOf(k) < index ? "opacity-60" : ""}>{l}</Badge>
          </React.Fragment>
        ))}
      </div>
      {canManage && allowed.length > 0 && (
        <div className="flex flex-wrap items-center gap-2">
          <span className="text-sm text-muted-foreground">Passer à :</span>
          {allowed.map((s) => (
            <Button key={s} size="sm" variant={s === "abandoned" ? "outline" : "default"} onClick={() => {
              if (s !== "abandoned" || confirm("Abandonner ce projet ? Il ne pourra plus être modifié.")) go(s)
            }}>{label(STATUS, s)}</Button>
          ))}
        </div>
      )}
      {project.status === "running" && canManage && <p className="text-xs text-muted-foreground">La clôture se fait depuis « Clôture et capitalisation ».</p>}
    </div>
  )
}

/** Formulaire des champs d'un projet (identification, cadrage…). */
export function ProjectFieldsForm({ project, fields, canManage, reload, title, description }: SectionProps & {
  fields: FieldDef[]; reload: () => void; title: string; description: string
}) {
  const [values, setValues] = React.useState<Record<string, string>>({})
  const [busy, setBusy] = React.useState(false)
  React.useEffect(() => {
    const v: Record<string, string> = {}
    for (const f of fields) v[f.name] = toInput(f.type, (project as unknown as Record<string, unknown>)[f.name])
    setValues(v)
  }, [project, fields])
  const locked = !canManage || ["closed", "abandoned"].includes(project.status)
  async function save() {
    setBusy(true)
    try {
      await api(`/admin/projects/${project.id}`, { method: "PUT", body: toBody(fields, values) })
      toast.success("Enregistré"); reload()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }
  return (
    <section className="grid max-w-3xl gap-3">
      <div><h2 className="text-base font-semibold">{title}</h2><p className="text-sm text-muted-foreground">{description}</p></div>
      <fieldset disabled={locked} className="grid grid-cols-2 gap-3">
        <FormFields fields={fields} values={values} set={(n, v) => setValues((s) => ({ ...s, [n]: v }))} choices={(f) => f.options ?? []} />
      </fieldset>
      {!locked && <div><Button disabled={busy} onClick={save}>Enregistrer</Button></div>}
    </section>
  )
}

/** Carte récapitulative d'un projet (fiche, cadrage). */
export function ProjectSummary({ project, canFinance }: { project: Project; canFinance: boolean }) {
  const rows: [string, string][] = [
    ["Code", project.code], ["État", label(STATUS, project.status)],
    ["Portefeuille / programme", [project.portfolio, project.program].filter(Boolean).join(" / ") || "—"],
    ["Catégorie", project.category ?? "—"], ["Responsable", project.manager_id_name ?? "—"],
    ["Période", `${day(project.start_date)} → ${day(project.end_date)}`],
    ...(canFinance ? [["Budget", money(project.budget_amount, project.currency)] as [string, string]] : []),
  ]
  return (
    <dl className="grid grid-cols-[auto_1fr] gap-x-4 gap-y-1.5 text-sm">
      {rows.map(([k, v]) => (<React.Fragment key={k}><dt className="text-muted-foreground">{k}</dt><dd>{v}</dd></React.Fragment>))}
    </dl>
  )
}
