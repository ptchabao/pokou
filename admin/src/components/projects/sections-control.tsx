"use client"
/* eslint-disable @typescript-eslint/no-explicit-any */

import * as React from "react"
import { IconAlertTriangle, IconCheck, IconChartLine, IconTarget, IconX } from "@tabler/icons-react"
import { toast } from "sonner"

import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Progress } from "@/components/ui/progress"
import { Switch } from "@/components/ui/switch"
import { Textarea } from "@/components/ui/textarea"
import { ActivityList, ChartCard, StatWidget } from "@/components/widgets"
import { api } from "@/lib/api"
import { useApi } from "@/lib/auth"
import {
  CHANGE_STATUS, DELIV_STATUS, IND_KIND, QUALITY_KIND, QUALITY_RESULT, QUALITY_STATUS, RISK_STATUS, SEVERITY,
  day, label, money, riskLevel,
} from "@/lib/projects"
import { CrudSection, FieldDef } from "./crud"
import { FilterSelect } from "./filter-select"
import { Pill, useWbsOptions, type SectionProps } from "./sections"

type R = { id: number; [k: string]: any }
const sp = (s: string | null | undefined) => (s ? s : "—")

// ── 14. Risques ────────────────────────────────────────────────────────
const LEVEL_BG: Record<string, string> = {
  danger: "bg-destructive/80 text-white", gold: "bg-chart-2/70", info: "bg-info/40", success: "bg-success/30",
}

export function RiskMatrix({ risks }: { risks: R[] }) {
  const open = risks.filter((r) => r.status === "open")
  return (
    <div className="inline-grid grid-cols-[auto_repeat(5,3.5rem)] gap-1 text-xs">
      <span />
      {[1, 2, 3, 4, 5].map((i) => <span key={i} className="text-center text-muted-foreground">Impact {i}</span>)}
      {[5, 4, 3, 2, 1].map((p) => (
        <React.Fragment key={p}>
          <span className="self-center pr-2 text-right text-muted-foreground">Proba. {p}</span>
          {[1, 2, 3, 4, 5].map((i) => {
            const n = open.filter((r) => r.probability === p && r.impact === i).length
            return (
              <div key={i} title={`Criticité ${p * i}`}
                className={`flex h-12 items-center justify-center rounded font-semibold ${LEVEL_BG[riskLevel(p * i).tone]}`}>
                {n > 0 ? n : ""}
              </div>
            )
          })}
        </React.Fragment>
      ))}
    </div>
  )
}

export function RisksSection({ project, canManage }: SectionProps) {
  const all = useApi<{ items: R[] }>(`/admin/projects/${project.id}/risks`)
  const [status, setStatus] = React.useState("")
  return (
    <div className="flex flex-col gap-6">
      <ChartCard title="Matrice des risques ouverts" description="Probabilité × impact = criticité (1 à 25) : faible, modéré, élevé, critique (15 et plus).">
        <RiskMatrix risks={all.data?.items ?? []} />
      </ChartCard>
      <CrudSection<R> projectId={project.id} resource="risks" canManage={canManage} noun="risque" title="Registre des risques"
        description="Probabilité, impact, mesures de réduction et plan de réponse. La criticité est calculée par le serveur."
        query={status ? `status=${status}` : undefined} onChange={all.reload} defaults={{ probability: "3", impact: "3", status: "open" }}
        toolbarExtra={<FilterSelect value={status} onChange={setStatus} options={RISK_STATUS} placeholder="Tous états" />}
        fields={[
          { name: "title", label: "Risque", required: true },
          { name: "category", label: "Catégorie", half: true },
          { name: "status", label: "État", type: "select", options: RISK_STATUS, required: true, half: true },
          { name: "probability", label: "Probabilité (1 à 5)", type: "number", half: true },
          { name: "impact", label: "Impact (1 à 5)", type: "number", half: true },
          { name: "owner_id", label: "Responsable", type: "select", lookup: "people" },
          { name: "description", label: "Description", type: "textarea" },
          { name: "mitigation", label: "Mesures de réduction", type: "textarea" },
          { name: "response_plan", label: "Plan de réponse", type: "textarea" },
        ]}
        columns={[
          { header: "Risque", cell: (r) => <div><div className="font-medium">{r.title}</div><div className="text-xs text-muted-foreground">{r.category ?? ""}</div></div> },
          { header: "P × I", cell: (r) => `${r.probability} × ${r.impact}` },
          { header: "Criticité", sortValue: (r) => r.criticality, cell: (r) => {
            const l = riskLevel(r.criticality)
            return <Badge variant={l.tone === "danger" ? "destructive" : "outline"}>{r.criticality} · {l.label}</Badge>
          } },
          { header: "État", cell: (r) => <Pill opts={RISK_STATUS} value={r.status} /> },
          { header: "Responsable", cell: (r) => sp(r.owner_id_name) },
        ]} />
    </div>
  )
}

// ── 15. Suivi et contrôle ──────────────────────────────────────────────
type Summary = {
  progress: { actual: number; planned: number; leaves: number }
  alerts: { level: string; kind: string; text: string }[]
  budget: Record<string, number> | null
  indicators: R[]
  risks: { open: number; critical: number; max: number }
}

export function TrackingSection({ project, canManage }: SectionProps) {
  const sum = useApi<Summary>(`/admin/projects/${project.id}/summary`)
  const s = sum.data
  const gap = s ? s.progress.actual - s.progress.planned : 0
  return (
    <div className="flex flex-col gap-6">
      {sum.error && <p className="text-sm text-destructive">{sum.error}</p>}
      <div className="grid grid-cols-1 gap-4 @xl/main:grid-cols-2 @5xl/main:grid-cols-4">
        <StatWidget label="Avancement réel" icon={IconChartLine} tone="primary" value={s ? `${s.progress.actual} %` : "…"}
          hint={s ? `${s.progress.leaves} tâche${s.progress.leaves > 1 ? "s" : ""} suivie${s.progress.leaves > 1 ? "s" : ""}` : undefined} />
        <StatWidget label="Avancement prévu" icon={IconTarget} tone="info" value={s ? `${s.progress.planned} %` : "…"}
          hint={s ? (gap >= 0 ? `En avance de ${gap} point${gap > 1 ? "s" : ""}` : `En retard de ${-gap} point${-gap > 1 ? "s" : ""}`) : undefined} />
        <StatWidget label="Risques ouverts" icon={IconAlertTriangle} tone={s && s.risks.critical > 0 ? "danger" : "muted"} value={s ? String(s.risks.open) : "…"}
          hint={s ? `${s.risks.critical} critique${s.risks.critical > 1 ? "s" : ""}` : undefined} />
        {s?.budget ? (
          <StatWidget label="Coûts consommés" icon={IconChartLine} tone={s.budget.consumed > s.budget.reference && s.budget.reference > 0 ? "danger" : "gold"}
            value={money(s.budget.consumed, project.currency)} hint={`Sur ${money(s.budget.reference, project.currency)} de budget initial`} />
        ) : (
          <StatWidget label="Coûts" icon={IconChartLine} tone="muted" value="—" hint="Réservé à la permission budget" />
        )}
      </div>
      <div className="grid gap-4 @4xl/main:grid-cols-2">
        <ChartCard title="Réel contre prévu" description="Pondéré par la durée des tâches datées">
          <div className="grid gap-4">
            <div><div className="mb-1 flex justify-between text-sm"><span>Réel</span><span>{s?.progress.actual ?? 0} %</span></div><Progress value={s?.progress.actual ?? 0} className="h-3" /></div>
            <div><div className="mb-1 flex justify-between text-sm"><span>Prévu</span><span>{s?.progress.planned ?? 0} %</span></div><Progress value={s?.progress.planned ?? 0} className="h-3" /></div>
          </div>
        </ChartCard>
        <ChartCard title="Alertes" description="Retards, jalons dépassés, risques critiques, budget">
          {s && s.alerts.length === 0 && <p className="text-sm text-muted-foreground">Aucune alerte : le projet est dans les clous.</p>}
          <ActivityList items={(s?.alerts ?? []).map((a, i) => ({ key: String(i), title: a.text, tone: a.level === "danger" ? "danger" : "gold" }))} />
        </ChartCard>
      </div>
      <CrudSection<R> projectId={project.id} resource="indicators" canManage={canManage} noun="indicateur" title="Indicateurs"
        description="Performance, coût, délai, qualité ou impact : une cible et une valeur de départ, mesurées au fil du temps."
        onChange={sum.reload} defaults={{ kind: "performance" }}
        fields={indicatorFields}
        columns={[
          { header: "Indicateur", cell: (r) => <span className="font-medium">{r.name}</span> },
          { header: "Famille", cell: (r) => label(IND_KIND, r.kind) },
          { header: "Cible", cell: (r) => (r.target == null ? "—" : `${r.target} ${r.unit ?? ""}`) },
          { header: "Dernière mesure", cell: (r) => {
            const m = s?.indicators.find((i) => i.id === r.id)
            return m?.last_value == null ? "—" : `${m.last_value} ${r.unit ?? ""} (${day(m.last_at)})`
          } },
          { header: "Atteinte", cell: (r) => {
            const m = s?.indicators.find((i) => i.id === r.id)
            return m?.achievement_pct == null ? "—" : `${m.achievement_pct} %`
          } },
        ]} />
      <MeasurementForm projectId={project.id} indicators={s?.indicators ?? []} onSaved={sum.reload} canManage={canManage} />
    </div>
  )
}

const indicatorFields: FieldDef[] = [
  { name: "name", label: "Indicateur", required: true },
  { name: "kind", label: "Famille", type: "select", options: IND_KIND, required: true, half: true },
  { name: "unit", label: "Unité", half: true },
  { name: "baseline", label: "Valeur de départ", type: "number", half: true },
  { name: "target", label: "Cible", type: "number", half: true },
  { name: "description", label: "Définition", type: "textarea" },
]

/** Saisie rapide d'une mesure (valeur du jour) sur un indicateur. */
export function MeasurementForm({ projectId, indicators, onSaved, canManage }: {
  projectId: number; indicators: R[]; onSaved: () => void; canManage: boolean
}) {
  const [ind, setInd] = React.useState("")
  const [value, setValue] = React.useState("")
  const [date, setDate] = React.useState(new Date().toISOString().slice(0, 10))
  if (!canManage || indicators.length === 0) return null
  async function save() {
    if (!ind || value === "") { toast.error("Choisis un indicateur et une valeur"); return }
    try {
      await api(`/admin/projects/${projectId}/measurements`, { body: { indicator_id: Number(ind), value: Number(value), measured_at: date } })
      toast.success("Mesure enregistrée"); setValue(""); onSaved()
    } catch (e) { toast.error((e as Error).message) }
  }
  return (
    <div className="flex flex-wrap items-end gap-3 rounded-lg border p-3">
      <div className="grid gap-1.5"><Label>Nouvelle mesure</Label>
        <FilterSelect value={ind} onChange={setInd} options={indicators.map((i) => [String(i.id), i.name])} placeholder="Indicateur…" /></div>
      <div className="grid gap-1.5"><Label htmlFor="mv">Valeur</Label><Input id="mv" type="number" className="w-32" value={value} onChange={(e) => setValue(e.target.value)} /></div>
      <div className="grid gap-1.5"><Label htmlFor="md">Date</Label><Input id="md" type="date" className="w-40" value={date} onChange={(e) => setDate(e.target.value)} /></div>
      <Button onClick={save}>Enregistrer la mesure</Button>
    </div>
  )
}

// ── 16. Qualité ────────────────────────────────────────────────────────
export function QualitySection({ project, canManage }: SectionProps) {
  const wbs = useWbsOptions(project.id)
  const [kind, setKind] = React.useState("")
  return (
    <CrudSection<R> projectId={project.id} resource="quality" canManage={canManage} noun="élément qualité" title="Qualité"
      description="Critères d'acceptation, contrôles, non-conformités et actions correctives."
      query={kind ? `kind=${kind}` : undefined} lookups={{ wbs: wbs.opts }} defaults={{ kind: "control", status: "open" }}
      toolbarExtra={<FilterSelect value={kind} onChange={setKind} options={QUALITY_KIND} placeholder="Tous types" />}
      fields={[
        { name: "title", label: "Intitulé", required: true },
        { name: "kind", label: "Type", type: "select", options: QUALITY_KIND, required: true, half: true },
        { name: "status", label: "État", type: "select", options: QUALITY_STATUS, required: true, half: true },
        { name: "result", label: "Résultat du contrôle", type: "select", options: QUALITY_RESULT, half: true },
        { name: "severity", label: "Gravité", type: "select", options: SEVERITY, half: true },
        { name: "wbs_id", label: "Élément concerné", type: "select", lookup: "wbs" },
        { name: "owner_id", label: "Responsable", type: "select", lookup: "people", half: true },
        { name: "due_date", label: "Échéance", type: "date", half: true },
        { name: "description", label: "Description", type: "textarea" },
      ]}
      columns={[
        { header: "Intitulé", cell: (r) => <span className="font-medium">{r.title}</span> },
        { header: "Type", cell: (r) => <Badge variant="outline">{label(QUALITY_KIND, r.kind)}</Badge> },
        { header: "Résultat", cell: (r) => <Pill opts={QUALITY_RESULT} value={r.result} /> },
        { header: "Gravité", cell: (r) => <Pill opts={SEVERITY} value={r.severity} /> },
        { header: "État", cell: (r) => <Pill opts={QUALITY_STATUS} value={r.status} /> },
        { header: "Responsable", cell: (r) => sp(r.owner_id_name) },
        { header: "Échéance", cell: (r) => day(r.due_date) },
      ]} />
  )
}

// ── 17. Changements et validations ─────────────────────────────────────
export function ChangesSection({ project, canManage, canFinance }: SectionProps) {
  const [status, setStatus] = React.useState("")
  async function decide(id: number, decision: "approved" | "rejected", reload: () => void) {
    const note = prompt(decision === "approved" ? "Note d'approbation (facultative)" : "Motif du refus") ?? undefined
    if (note === undefined) return
    try {
      await api(`/admin/projects/${project.id}/changes/${id}/decide`, { body: { decision, note } })
      toast.success(decision === "approved" ? "Demande approuvée" : "Demande refusée"); reload()
    } catch (e) { toast.error((e as Error).message) }
  }
  return (
    <CrudSection<R> projectId={project.id} resource="changes" canManage={canManage} noun="demande de changement"
      title="Demandes de changement" description="Demande, analyse d'impact (périmètre, coût, délai), puis approbation ou refus. Une demande doit être « soumise » avant d'être décidée."
      query={status ? `status=${status}` : undefined} defaults={{ status: "draft" }}
      toolbarExtra={<FilterSelect value={status} onChange={setStatus} options={CHANGE_STATUS} placeholder="Tous états" />}
      fields={[
        { name: "title", label: "Changement demandé", required: true },
        { name: "description", label: "Description", type: "textarea" },
        { name: "impact_scope", label: "Impact sur le périmètre", type: "textarea" },
        ...(canFinance ? [{ name: "impact_cost", label: "Impact sur le coût (FCFA)", type: "number" as const, half: true }] : []),
        { name: "impact_days", label: "Impact sur les délais (jours)", type: "number", half: true },
        { name: "status", label: "État", type: "select", options: CHANGE_STATUS.filter(([k]) => ["draft", "submitted", "implemented"].includes(k)), half: true,
          hint: "L'approbation se fait avec les boutons de la liste." },
      ]}
      columns={[
        { header: "Demande", cell: (r) => <div><div className="font-medium">{r.title}</div><div className="text-xs text-muted-foreground">Par {sp(r.requested_by_name)}</div></div> },
        { header: "Coût", cell: (r) => (r.impact_cost == null ? "—" : money(r.impact_cost, project.currency)) },
        { header: "Délai", cell: (r) => (r.impact_days == null ? "—" : `${r.impact_days > 0 ? "+" : ""}${r.impact_days} j`) },
        { header: "État", cell: (r) => <Pill opts={CHANGE_STATUS} value={r.status} /> },
        { header: "Décision", cell: (r) => (r.decided_by_name ? `${r.decided_by_name}${r.decision_note ? " : " + r.decision_note : ""}` : "—") },
      ]}
      rowActions={(r, reload) => canManage && r.status === "submitted" ? (
        <>
          <Button size="sm" variant="outline" onClick={() => decide(r.id, "approved", reload)}><IconCheck />Approuver</Button>
          <Button size="sm" variant="outline" onClick={() => decide(r.id, "rejected", reload)}><IconX />Refuser</Button>
        </>
      ) : null} />
  )
}

// ── 18. Livrables ──────────────────────────────────────────────────────
export function DeliverablesSection({ project, canManage }: SectionProps) {
  const wbs = useWbsOptions(project.id)
  const [status, setStatus] = React.useState("")
  return (
    <CrudSection<R> projectId={project.id} resource="deliverables" canManage={canManage} noun="livrable" title="Livrables et résultats"
      description="Livrables attendus et obtenus, preuves, validation et réception. Valider ou réceptionner trace qui et quand."
      query={status ? `status=${status}` : undefined} lookups={{ wbs: wbs.opts }} defaults={{ status: "expected" }}
      toolbarExtra={<FilterSelect value={status} onChange={setStatus} options={DELIV_STATUS} placeholder="Tous états" />}
      fields={[
        { name: "name", label: "Livrable", required: true },
        { name: "status", label: "État", type: "select", options: DELIV_STATUS, required: true, half: true },
        { name: "wbs_id", label: "Élément de WBS", type: "select", lookup: "wbs", half: true },
        { name: "expected_date", label: "Date attendue", type: "date", half: true },
        { name: "obtained_date", label: "Date obtenue", type: "date", half: true },
        { name: "evidence_url", label: "Preuve (lien)" },
        { name: "description", label: "Description / critères", type: "textarea" },
      ]}
      columns={[
        { header: "Livrable", cell: (r) => <span className="font-medium">{r.name}</span> },
        { header: "État", cell: (r) => <Pill opts={DELIV_STATUS} value={r.status} /> },
        { header: "Attendu", cell: (r) => day(r.expected_date) },
        { header: "Obtenu", cell: (r) => day(r.obtained_date) },
        { header: "Validé par", cell: (r) => sp(r.validated_by_name) },
        { header: "Preuve", cell: (r) => r.evidence_url ? <a className="text-primary underline" href={r.evidence_url} target="_blank" rel="noreferrer" onClick={(e) => e.stopPropagation()}>Lien</a> : "—" },
      ]} />
  )
}

// ── 19. Évaluation et impact ───────────────────────────────────────────
type Loose = { [k: string]: any }

function useSingleton(projectId: number, name: "evaluation" | "closure") {
  const q = useApi<Loose>(`/admin/projects/${projectId}/${name}`)
  const [v, setV] = React.useState<Loose>({})
  React.useEffect(() => { if (q.data) setV(q.data) }, [q.data])
  async function save(extra?: Loose) {
    try {
      const body = { ...v, ...extra }
      for (const k of ["id", "project_id", "created_at", "updated_at", "evaluated_by", "closed_at", "closed_by"]) delete body[k]
      await api(`/admin/projects/${projectId}/${name}`, { method: "PUT", body })
      toast.success("Enregistré"); q.reload()
    } catch (e) { toast.error((e as Error).message) }
  }
  return { v, set: (patch: Loose) => setV((s) => ({ ...s, ...patch })), save, loaded: Boolean(q.data), reload: q.reload, error: q.error }
}

function Area({ id, text, value, set, rows = 3 }: { id: string; text: string; value: string | null; set: (v: string) => void; rows?: number }) {
  return <div className="grid gap-1.5"><Label htmlFor={id}>{text}</Label><Textarea id={id} rows={rows} value={value ?? ""} onChange={(e) => set(e.target.value)} /></div>
}

export function EvaluationSection({ project, canManage }: SectionProps) {
  const ev = useSingleton(project.id, "evaluation")
  const sum = useApi<Summary>(`/admin/projects/${project.id}/summary`)
  const impact = (sum.data?.indicators ?? []).filter((i) => i.kind === "impact")
  return (
    <div className="flex flex-col gap-6">
      <section className="grid max-w-3xl gap-3">
        <h2 className="text-base font-semibold">Évaluation du projet</h2>
        <p className="text-sm text-muted-foreground">Atteinte des objectifs, effets, bénéfices et enseignements.</p>
        {ev.error && <p className="text-sm text-destructive">{ev.error}</p>}
        <div className="grid max-w-xs gap-1.5">
          <Label htmlFor="ev-ach">Atteinte des objectifs (%)</Label>
          <Input id="ev-ach" type="number" min={0} max={100} disabled={!canManage} value={ev.v.objectives_achievement ?? ""}
            onChange={(e) => ev.set({ objectives_achievement: e.target.value === "" ? null : Number(e.target.value) })} />
        </div>
        <Area id="ev-eff" text="Effets observés" value={ev.v.effects} set={(x) => ev.set({ effects: x })} />
        <Area id="ev-ben" text="Bénéfices" value={ev.v.benefits} set={(x) => ev.set({ benefits: x })} />
        <Area id="ev-con" text="Conclusions" value={ev.v.conclusions} set={(x) => ev.set({ conclusions: x })} />
        <div className="grid max-w-xs gap-1.5">
          <Label htmlFor="ev-date">Date de l&apos;évaluation</Label>
          <Input id="ev-date" type="date" disabled={!canManage} value={(ev.v.evaluated_at ?? "").slice(0, 10)} onChange={(e) => ev.set({ evaluated_at: e.target.value || null })} />
        </div>
        {canManage && <div><Button onClick={() => ev.save()}>Enregistrer l&apos;évaluation</Button></div>}
      </section>
      <CrudSection<R> projectId={project.id} resource="indicators" canManage={canManage} noun="indicateur" title="Indicateurs d'impact"
        description="Les indicateurs de la famille « Impact » mesurent les effets du projet ; les mesures se saisissent dans « Suivi et contrôle »."
        query="kind=impact" onChange={sum.reload} defaults={{ kind: "impact" }} fields={indicatorFields}
        columns={[
          { header: "Indicateur", cell: (r) => <span className="font-medium">{r.name}</span> },
          { header: "Départ", cell: (r) => (r.baseline == null ? "—" : `${r.baseline} ${r.unit ?? ""}`) },
          { header: "Cible", cell: (r) => (r.target == null ? "—" : `${r.target} ${r.unit ?? ""}`) },
          { header: "Dernière mesure", cell: (r) => {
            const m = impact.find((i) => i.id === r.id)
            return m?.last_value == null ? "—" : `${m.last_value} ${r.unit ?? ""}`
          } },
          { header: "Atteinte", cell: (r) => {
            const m = impact.find((i) => i.id === r.id)
            return m?.achievement_pct == null ? "—" : <div className="flex items-center gap-2"><Progress value={Math.min(100, m.achievement_pct)} className="h-2 w-20" />{m.achievement_pct} %</div>
          } },
        ]} />
    </div>
  )
}

// ── 20. Clôture et capitalisation ──────────────────────────────────────
export function ClosureSection({ project, canManage, reload }: SectionProps & { reload: () => void }) {
  const c = useSingleton(project.id, "closure")
  const closed = project.status === "closed"
  const checks: [string, boolean][] = [
    ["Réception définitive datée", Boolean(c.v.final_acceptance_date)],
    ["Clôture financière", Boolean(c.v.financial_closed)],
    ["Bilan rédigé", Boolean((c.v.report ?? "").trim())],
    ["Leçons apprises consignées", Boolean((c.v.lessons_learned ?? "").trim())],
  ]
  async function close() {
    if (!confirm("Clôturer définitivement ce projet ? Il ne pourra plus être modifié.")) return
    try {
      await c.save()
      await api(`/admin/projects/${project.id}/close`, { method: "POST", body: {} })
      toast.success("Projet clôturé"); reload(); c.reload()
    } catch (e) { toast.error((e as Error).message) }
  }
  return (
    <section className="grid max-w-3xl gap-3">
      <h2 className="text-base font-semibold">Clôture du projet</h2>
      <p className="text-sm text-muted-foreground">Bilan, réception définitive, clôture financière, archivage et leçons apprises.</p>
      {c.error && <p className="text-sm text-destructive">{c.error}</p>}
      {closed && <Badge className="w-fit">Projet clôturé le {day(c.v.closed_at)}</Badge>}
      <Area id="cl-rep" text="Bilan du projet" value={c.v.report} set={(x) => c.set({ report: x })} rows={5} />
      <div className="grid max-w-xs gap-1.5">
        <Label htmlFor="cl-acc">Réception définitive le</Label>
        <Input id="cl-acc" type="date" disabled={!canManage || closed} value={(c.v.final_acceptance_date ?? "").slice(0, 10)}
          onChange={(e) => c.set({ final_acceptance_date: e.target.value || null })} />
      </div>
      <div className="flex items-center justify-between rounded-lg border p-3">
        <div><div className="text-sm font-medium">Clôture financière</div><div className="text-xs text-muted-foreground">Tous les engagements sont soldés.</div></div>
        <Switch disabled={!canManage || closed} checked={Boolean(c.v.financial_closed)} onCheckedChange={(x) => c.set({ financial_closed: x })} />
      </div>
      <div className="flex items-center justify-between rounded-lg border p-3">
        <div><div className="text-sm font-medium">Archivage</div><div className="text-xs text-muted-foreground">Les documents sont rangés et conservés.</div></div>
        <Switch disabled={!canManage || closed} checked={Boolean(c.v.archived)} onCheckedChange={(x) => c.set({ archived: x })} />
      </div>
      <Area id="cl-les" text="Leçons apprises (capitalisation)" value={c.v.lessons_learned} set={(x) => c.set({ lessons_learned: x })} rows={5} />
      <ul className="grid gap-1 text-sm">
        {checks.map(([t, ok]) => (
          <li key={t} className="flex items-center gap-2">{ok ? <IconCheck className="size-4 text-success" /> : <IconX className="size-4 text-muted-foreground" />}{t}</li>
        ))}
      </ul>
      {canManage && !closed && (
        <div className="flex flex-wrap gap-2">
          <Button variant="outline" onClick={() => c.save()}>Enregistrer le dossier</Button>
          <Button disabled={!["running", "suspended"].includes(project.status)} onClick={close}>Clôturer le projet</Button>
          {!["running", "suspended"].includes(project.status) && (
            <span className="self-center text-xs text-muted-foreground">Seul un projet en cours ou suspendu se clôture.</span>
          )}
        </div>
      )}
    </section>
  )
}
