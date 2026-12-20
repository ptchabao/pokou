"use client"
/* eslint-disable @typescript-eslint/no-explicit-any */

import * as React from "react"
import { IconDownload, IconMessage } from "@tabler/icons-react"
import { toast } from "sonner"

import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Dialog, DialogContent, DialogDescription, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Progress } from "@/components/ui/progress"
import { Textarea } from "@/components/ui/textarea"
import { StatWidget } from "@/components/widgets"
import { IconCash, IconCoins, IconReceipt, IconScale } from "@tabler/icons-react"
import { api, getToken, when } from "@/lib/api"
import { useApi } from "@/lib/auth"
import { openMedia } from "@/lib/download"
import {
  BUDGET_KIND, DOC_TYPE, ITEM_KIND, ITEM_STATUS, MEETING_STATUS, MILESTONE_STATUS, PRIORITY, PURCHASE_STATUS,
  RES_KIND, STAKE_KIND, TASK_STATUS, WBS_KIND, day, label, money, type Opt, type Project,
} from "@/lib/projects"
import { CrudSection } from "./crud"
import { FilterSelect } from "./filter-select"
import { Gantt, type GanttData } from "./gantt"

export type SectionProps = { project: Project; canManage: boolean; canFinance: boolean }
type R = { id: number; [k: string]: any }

const TONE: Record<string, "default" | "outline" | "secondary" | "destructive"> = {
  done: "default", validated: "default", received: "default", approved: "default", reached: "default", held: "default",
  blocked: "destructive", rejected: "destructive", missed: "destructive", fail: "destructive", critical: "destructive",
}
export function Pill({ opts, value }: { opts: Opt[]; value: string | null }) {
  if (!value) return <span className="text-muted-foreground">—</span>
  return <Badge variant={TONE[value] ?? "outline"}>{label(opts, value)}</Badge>
}

/** Éléments de WBS d'un projet, pour les listes de choix. */
export function useWbsOptions(projectId: number): { opts: Opt[]; items: R[]; reload: () => void } {
  const w = useApi<{ items: R[] }>(`/admin/projects/${projectId}/wbs`)
  const items = w.data?.items ?? []
  return { opts: items.map((i) => [String(i.id), `${i.code ? i.code + " · " : ""}${i.name}`]), items, reload: w.reload }
}

/** Les éléments dans l'ordre de l'arbre, avec leur profondeur. */
export function treeOrder(rows: R[]): R[] {
  const ids = new Set(rows.map((r) => r.id))
  const kids = new Map<number | null, R[]>()
  for (const r of rows) {
    const k = r.parent_id != null && ids.has(r.parent_id) ? r.parent_id : null
    kids.set(k, [...(kids.get(k) ?? []), r])
  }
  const out: R[] = []
  const walk = (p: number | null, depth: number) => {
    for (const r of kids.get(p) ?? []) { out.push({ ...r, depth }); walk(r.id, depth + 1) }
  }
  walk(null, 0)
  return out
}

const sp = (s: string | null | undefined) => (s ? s : "—")

// ── 4. Structuration (WBS) ─────────────────────────────────────────────
export function WbsSection({ project, canManage }: SectionProps) {
  const wbs = useWbsOptions(project.id)
  return (
    <CrudSection<R> projectId={project.id} resource="wbs" canManage={canManage} noun="élément de WBS"
      title="Structure de découpage" onChange={wbs.reload}
      description="Programmes, phases, lots, activités, tâches et sous-tâches : l'arbre du projet. Les dates et l'avancement des feuilles alimentent le Gantt et le suivi."
      lookups={{ wbs: wbs.opts }} defaults={{ kind: "task", status: "todo", priority: "normal", progress: "0" }}
      transform={treeOrder}
      fields={[
        { name: "name", label: "Intitulé", required: true },
        { name: "kind", label: "Type", type: "select", options: WBS_KIND, required: true, half: true },
        { name: "code", label: "Code WBS", half: true, placeholder: "1.2.3" },
        { name: "parent_id", label: "Rattaché à", type: "select", lookup: "wbs" },
        { name: "start_date", label: "Début", type: "date", half: true },
        { name: "end_date", label: "Fin", type: "date", half: true },
        { name: "status", label: "État", type: "select", options: TASK_STATUS, required: true, half: true },
        { name: "progress", label: "Avancement (%)", type: "number", half: true },
        { name: "assignee_id", label: "Responsable", type: "select", lookup: "people", half: true },
        { name: "priority", label: "Priorité", type: "select", options: PRIORITY, required: true, half: true },
        { name: "description", label: "Description", type: "textarea" },
      ]}
      columns={[
        { header: "Élément", cell: (r) => (
          <div style={{ paddingLeft: (r.depth ?? 0) * 18 }} className="flex items-center gap-2">
            {r.code && <span className="text-xs text-muted-foreground">{r.code}</span>}
            <span className={["program", "phase", "package"].includes(r.kind) ? "font-semibold" : ""}>{r.name}</span>
          </div>
        ) },
        { header: "Type", cell: (r) => label(WBS_KIND, r.kind) },
        { header: "Dates", cell: (r) => (r.start_date || r.end_date ? `${day(r.start_date)} → ${day(r.end_date)}` : "—") },
        { header: "État", cell: (r) => <Pill opts={TASK_STATUS} value={r.status} /> },
        { header: "Avancement", className: "w-32", cell: (r) => (
          <div className="flex items-center gap-2"><Progress value={r.progress} className="h-2" /><span className="text-xs">{r.progress} %</span></div>
        ) },
        { header: "Responsable", cell: (r) => sp(r.assignee_id_name) },
      ]} />
  )
}

// ── 5. Planification : Gantt, jalons, dépendances ──────────────────────
export function PlanningSection({ project, canManage }: SectionProps) {
  const gantt = useApi<GanttData & { error?: string | null }>(`/admin/projects/${project.id}/gantt`)
  const wbs = useWbsOptions(project.id)
  const reloadAll = () => { gantt.reload() }
  const byId = new Map(wbs.opts)
  return (
    <div className="flex flex-col gap-6">
      {gantt.error && <p className="text-sm text-destructive">{gantt.error}</p>}
      {gantt.data?.error && <p className="text-sm text-destructive">Les dépendances forment une boucle : le chemin critique n&apos;est pas calculé.</p>}
      {gantt.data && (
        <>
          <Gantt data={gantt.data} />
          {gantt.data.critical_path.length > 0 && (
            <p className="text-sm"><b>Chemin critique :</b> {gantt.data.critical_path.map((id) => byId.get(String(id)) ?? `#${id}`).join(" → ")}</p>
          )}
        </>
      )}
      <CrudSection<R> projectId={project.id} resource="milestones" canManage={canManage} noun="jalon" title="Jalons"
        description="Les dates clés : elles apparaissent en losanges sur le diagramme." onChange={reloadAll}
        lookups={{ wbs: wbs.opts }} defaults={{ status: "planned" }}
        fields={[
          { name: "name", label: "Jalon", required: true },
          { name: "due_date", label: "Échéance", type: "date", required: true, half: true },
          { name: "status", label: "État", type: "select", options: MILESTONE_STATUS, required: true, half: true },
          { name: "wbs_id", label: "Lié à l'élément", type: "select", lookup: "wbs" },
          { name: "notes", label: "Notes", type: "textarea" },
        ]}
        columns={[
          { header: "Jalon", cell: (r) => <span className="font-medium">{r.name}</span> },
          { header: "Échéance", sortValue: (r) => r.due_date, cell: (r) => day(r.due_date) },
          { header: "État", cell: (r) => <Pill opts={MILESTONE_STATUS} value={r.status} /> },
          { header: "Élément", cell: (r) => byId.get(String(r.wbs_id)) ?? "—" },
        ]} />
      <CrudSection<R> projectId={project.id} resource="dependencies" canManage={canManage} noun="dépendance"
        title="Dépendances (fin → début)" onChange={reloadAll} lookups={{ wbs: wbs.opts }} defaults={{ lag_days: "0" }}
        description="Le successeur ne peut commencer qu'après la fin du prédécesseur, plus le décalage. Les boucles sont refusées."
        fields={[
          { name: "predecessor_id", label: "Prédécesseur", type: "select", lookup: "wbs", required: true },
          { name: "successor_id", label: "Successeur", type: "select", lookup: "wbs", required: true },
          { name: "lag_days", label: "Décalage (jours)", type: "number", half: true },
        ]}
        columns={[
          { header: "Prédécesseur", cell: (r) => byId.get(String(r.predecessor_id)) ?? `#${r.predecessor_id}` },
          { header: "Successeur", cell: (r) => byId.get(String(r.successor_id)) ?? `#${r.successor_id}` },
          { header: "Décalage", cell: (r) => `${r.lag_days} j` },
        ]} />
    </div>
  )
}

// ── 6. Ressources ──────────────────────────────────────────────────────
export function ResourcesSection({ project, canManage, canFinance }: SectionProps) {
  const res = useApi<{ items: R[] }>(`/admin/projects/${project.id}/resources`)
  const wbs = useWbsOptions(project.id)
  const resOpts: Opt[] = (res.data?.items ?? []).map((r) => [String(r.id), `${r.name} (${label(RES_KIND, r.kind)})`])
  const resName = new Map(resOpts)
  const wbsName = new Map(wbs.opts)
  const [kind, setKind] = React.useState("")
  return (
    <div className="flex flex-col gap-6">
      <CrudSection<R> projectId={project.id} resource="resources" canManage={canManage} noun="ressource" title="Ressources du projet"
        description="Personnel, équipements, matériels et véhicules, avec leur capacité." query={kind ? `kind=${kind}` : undefined}
        onChange={res.reload} defaults={{ kind: "person", capacity_pct: "100" }}
        toolbarExtra={<FilterSelect value={kind} onChange={setKind} options={RES_KIND} placeholder="Tous types" />}
        fields={[
          { name: "name", label: "Nom", required: true },
          { name: "kind", label: "Type", type: "select", options: RES_KIND, required: true, half: true },
          { name: "capacity_pct", label: "Capacité (%)", type: "number", half: true, hint: "100 % = temps plein ou usage permanent." },
          { name: "user_id", label: "Membre de l'équipe console", type: "select", lookup: "people", half: true },
          ...(canFinance ? [{ name: "unit_cost", label: "Coût unitaire (FCFA)", type: "number" as const, half: true }] : []),
          { name: "notes", label: "Notes", type: "textarea" },
        ]}
        columns={[
          { header: "Ressource", cell: (r) => <span className="font-medium">{r.name}</span> },
          { header: "Type", cell: (r) => label(RES_KIND, r.kind) },
          { header: "Capacité", cell: (r) => `${r.capacity_pct} %` },
          { header: "Coût unitaire", cell: (r) => (r.unit_cost == null ? "—" : money(r.unit_cost, r.currency)) },
        ]} />
      <CrudSection<R> projectId={project.id} resource="assignments" canManage={canManage} noun="affectation" title="Affectations"
        description="Qui ou quoi sert sur quel élément de la structure, et à quel taux (au-delà de 100 % cumulés, la ressource est surchargée)."
        lookups={{ res: resOpts, wbs: wbs.opts }} defaults={{ allocation_pct: "100" }}
        fields={[
          { name: "resource_id", label: "Ressource", type: "select", lookup: "res", required: true },
          { name: "wbs_id", label: "Élément de WBS", type: "select", lookup: "wbs" },
          { name: "allocation_pct", label: "Taux (%)", type: "number", half: true },
          { name: "start_date", label: "Du", type: "date", half: true },
          { name: "end_date", label: "Au", type: "date", half: true },
        ]}
        columns={[
          { header: "Ressource", cell: (r) => resName.get(String(r.resource_id)) ?? "—" },
          { header: "Élément", cell: (r) => wbsName.get(String(r.wbs_id)) ?? "Projet entier" },
          { header: "Taux", cell: (r) => `${r.allocation_pct} %` },
          { header: "Période", cell: (r) => (r.start_date || r.end_date ? `${day(r.start_date)} → ${day(r.end_date)}` : "—") },
        ]} />
    </div>
  )
}

// ── 7. Budget et finances ──────────────────────────────────────────────
export function BudgetSection({ project, canManage, canFinance }: SectionProps) {
  const sum = useApi<{ budget: Record<string, number> | null }>(canFinance ? `/admin/projects/${project.id}/summary` : null)
  const wbs = useWbsOptions(project.id)
  const [kind, setKind] = React.useState("")
  if (!canFinance) {
    return <p className="rounded-lg border border-dashed p-8 text-center text-sm text-muted-foreground">
      Le budget est réservé aux rôles qui ont la permission « Voir et gérer le budget des projets ».
    </p>
  }
  const b = sum.data?.budget
  const cur = project.currency
  return (
    <div className="flex flex-col gap-5">
      <div className="grid grid-cols-1 gap-4 @xl/main:grid-cols-2 @5xl/main:grid-cols-4">
        <StatWidget label="Budget initial" icon={IconCash} tone="primary" value={b ? money(b.reference, cur) : "…"}
          hint={b ? `Estimation : ${money(b.estimate, cur)}` : undefined} />
        <StatWidget label="Financement" icon={IconCoins} tone="info" value={b ? money(b.financing, cur) : "…"}
          hint={b ? (b.funding_gap > 0 ? `Reste à financer : ${money(b.funding_gap, cur)}` : "Financement couvert") : undefined} />
        <StatWidget label="Dépenses + engagements" icon={IconReceipt} tone="gold" value={b ? money(b.consumed, cur) : "…"}
          hint={b ? `Dont engagé : ${money(b.commitment, cur)}` : undefined} />
        <StatWidget label="Disponible" icon={IconScale} tone={b && b.available < 0 ? "danger" : "success"} value={b ? money(b.available, cur) : "…"}
          hint={b ? `Écart prévisionnel : ${money(b.variance, cur)}` : undefined} />
      </div>
      <CrudSection<R> projectId={project.id} resource="budget" canManage={canManage} noun="ligne de budget" title="Lignes budgétaires"
        description="Estimation, budget initial, financement, engagements, dépenses et prévisions. Disponible = budget initial − dépenses − engagements ; écart = budget initial − prévision (ou dépenses si aucune prévision)."
        query={kind ? `kind=${kind}` : undefined} onChange={sum.reload} lookups={{ wbs: wbs.opts }} defaults={{ kind: "expense", currency: cur }}
        toolbarExtra={<FilterSelect value={kind} onChange={setKind} options={BUDGET_KIND} placeholder="Tous types" />}
        fields={[
          { name: "kind", label: "Nature", type: "select", options: BUDGET_KIND, required: true, half: true },
          { name: "label", label: "Libellé", required: true },
          { name: "amount", label: `Montant (${cur === "XOF" ? "FCFA" : cur})`, type: "number", required: true, half: true },
          { name: "category", label: "Rubrique", half: true },
          { name: "line_date", label: "Date", type: "date", half: true },
          { name: "source", label: "Source / bailleur", half: true },
          { name: "wbs_id", label: "Élément de WBS", type: "select", lookup: "wbs" },
          { name: "notes", label: "Notes", type: "textarea" },
        ]}
        columns={[
          { header: "Nature", cell: (r) => <Badge variant="outline">{label(BUDGET_KIND, r.kind)}</Badge> },
          { header: "Libellé", cell: (r) => <div><div className="font-medium">{r.label}</div><div className="text-xs text-muted-foreground">{r.category ?? ""}</div></div> },
          { header: "Montant", className: "text-right tabular-nums", sortValue: (r) => r.amount, cell: (r) => money(r.amount, r.currency) },
          { header: "Date", sortValue: (r) => r.line_date, cell: (r) => day(r.line_date) },
          { header: "Source", cell: (r) => sp(r.source) },
        ]} />
    </div>
  )
}

// ── 8. Parties prenantes ───────────────────────────────────────────────
export function StakeholdersSection({ project, canManage }: SectionProps) {
  const [kind, setKind] = React.useState("")
  return (
    <CrudSection<R> projectId={project.id} resource="stakeholders" canManage={canManage} noun="partie prenante"
      title="Parties prenantes" description="Clients, partenaires, bailleurs, fournisseurs, bénéficiaires et autorités, avec leur influence et leur intérêt (1 à 5)."
      query={kind ? `kind=${kind}` : undefined} defaults={{ kind: "partner", influence: "3", interest: "3" }}
      toolbarExtra={<FilterSelect value={kind} onChange={setKind} options={STAKE_KIND} placeholder="Toutes catégories" />}
      fields={[
        { name: "name", label: "Nom", required: true },
        { name: "kind", label: "Catégorie", type: "select", options: STAKE_KIND, required: true, half: true },
        { name: "organization", label: "Organisation", half: true },
        { name: "contact", label: "Contact (téléphone, e-mail)" },
        { name: "influence", label: "Influence (1 à 5)", type: "number", half: true },
        { name: "interest", label: "Intérêt (1 à 5)", type: "number", half: true },
        { name: "notes", label: "Notes", type: "textarea" },
      ]}
      columns={[
        { header: "Nom", cell: (r) => <div><div className="font-medium">{r.name}</div><div className="text-xs text-muted-foreground">{r.organization ?? ""}</div></div> },
        { header: "Catégorie", cell: (r) => label(STAKE_KIND, r.kind) },
        { header: "Influence", sortValue: (r) => r.influence, cell: (r) => `${r.influence} / 5` },
        { header: "Intérêt", sortValue: (r) => r.interest, cell: (r) => `${r.interest} / 5` },
        { header: "Contact", cell: (r) => sp(r.contact) },
      ]} />
  )
}

// ── 9. Tâches et activités ─────────────────────────────────────────────
export function TaskComments({ projectId, task, onClose }: { projectId: number; task: R | null; onClose: () => void }) {
  const list = useApi<{ items: R[] }>(task ? `/admin/projects/${projectId}/comments?target_type=wbs&target_id=${task.id}` : null)
  const [text, setText] = React.useState("")
  async function send() {
    if (!task || !text.trim()) return
    try {
      await api(`/admin/projects/${projectId}/comments`, { body: { target_type: "wbs", target_id: task.id, body: text.trim() } })
      setText(""); list.reload()
    } catch (e) { toast.error((e as Error).message) }
  }
  return (
    <Dialog open={task !== null} onOpenChange={(o) => !o && onClose()}>
      <DialogContent className="max-h-[90vh] overflow-y-auto sm:max-w-lg">
        <DialogHeader>
          <DialogTitle>Commentaires · {task?.name}</DialogTitle>
          <DialogDescription>Échanges sur cette tâche.</DialogDescription>
        </DialogHeader>
        <div className="flex flex-col gap-2">
          {(list.data?.items ?? []).length === 0 && <p className="text-sm text-muted-foreground">Aucun commentaire.</p>}
          {(list.data?.items ?? []).map((c) => (
            <div key={c.id} className="rounded-md border p-2 text-sm">
              <div className="text-xs text-muted-foreground">{c.author_id_name ?? "—"} · {when(c.created_at)}</div>
              <div className="whitespace-pre-wrap">{c.body}</div>
            </div>
          ))}
        </div>
        <Textarea rows={2} value={text} placeholder="Ajouter un commentaire…" onChange={(e) => setText(e.target.value)} />
        <Button onClick={send} disabled={!text.trim()}>Publier</Button>
      </DialogContent>
    </Dialog>
  )
}

export function TasksSection({ project, canManage }: SectionProps) {
  const wbs = useWbsOptions(project.id)
  const [f, setF] = React.useState({ status: "", priority: "", assignee_id: "" })
  const [commenting, setCommenting] = React.useState<R | null>(null)
  const people = useApi<{ items: { id: number; name: string }[] }>("/admin/projects/people")
  const qs = Object.entries(f).filter(([, v]) => v).map(([k, v]) => `${k}=${v}`).join("&")
  const today = new Date().toISOString().slice(0, 10)
  return (
    <>
      <CrudSection<R> projectId={project.id} resource="wbs" canManage={canManage} noun="tâche" title="Tâches et activités"
        description="Attribution, responsables, priorités, délais et statuts. Les regroupements (phases, lots) se gèrent dans la structure WBS."
        query={qs} lookups={{ wbs: wbs.opts }} onChange={wbs.reload}
        defaults={{ kind: "task", status: "todo", priority: "normal", progress: "0" }}
        transform={(rows) => {
          const parents = new Set(rows.map((r) => r.parent_id).filter(Boolean))
          return rows.filter((r) => !parents.has(r.id))
        }}
        toolbarExtra={<>
          <FilterSelect value={f.status} onChange={(v) => setF((s) => ({ ...s, status: v }))} options={TASK_STATUS} placeholder="Tous statuts" />
          <FilterSelect value={f.priority} onChange={(v) => setF((s) => ({ ...s, priority: v }))} options={PRIORITY} placeholder="Toutes priorités" />
          <FilterSelect value={f.assignee_id} onChange={(v) => setF((s) => ({ ...s, assignee_id: v }))}
            options={(people.data?.items ?? []).map((p) => [String(p.id), p.name])} placeholder="Tous responsables" />
        </>}
        fields={[
          { name: "name", label: "Tâche", required: true },
          { name: "kind", label: "Type", type: "select", options: WBS_KIND, required: true, half: true },
          { name: "parent_id", label: "Rattachée à", type: "select", lookup: "wbs", half: true },
          { name: "assignee_id", label: "Responsable", type: "select", lookup: "people", half: true },
          { name: "priority", label: "Priorité", type: "select", options: PRIORITY, required: true, half: true },
          { name: "start_date", label: "Début", type: "date", half: true },
          { name: "end_date", label: "Échéance", type: "date", half: true },
          { name: "status", label: "Statut", type: "select", options: TASK_STATUS, required: true, half: true },
          { name: "progress", label: "Avancement (%)", type: "number", half: true },
          { name: "description", label: "Description", type: "textarea" },
        ]}
        columns={[
          { header: "Tâche", sortValue: (r) => r.name, cell: (r) => <span className="font-medium">{r.name}</span> },
          { header: "Responsable", sortValue: (r) => r.assignee_id_name, cell: (r) => sp(r.assignee_id_name) },
          { header: "Priorité", sortValue: (r) => PRIORITY.findIndex(([k]) => k === r.priority), cell: (r) => <Pill opts={PRIORITY} value={r.priority} /> },
          { header: "Échéance", sortValue: (r) => r.end_date, cell: (r) => (
            <span className={r.end_date && r.end_date < today && r.status !== "done" ? "font-medium text-destructive" : ""}>{day(r.end_date)}</span>
          ) },
          { header: "Statut", cell: (r) => <Pill opts={TASK_STATUS} value={r.status} /> },
          { header: "%", cell: (r) => `${r.progress} %` },
        ]}
        rowActions={(r) => <Button size="icon" variant="ghost" aria-label="Commentaires" onClick={() => setCommenting(r)}><IconMessage /></Button>} />
      <TaskComments projectId={project.id} task={commenting} onClose={() => setCommenting(null)} />
    </>
  )
}

// ── 10. Équipes et collaboration ───────────────────────────────────────
export function TeamSection({ project, canManage }: SectionProps) {
  const msgs = useApi<{ items: R[] }>(`/admin/projects/${project.id}/comments?target_type=project`)
  const [text, setText] = React.useState("")
  async function send() {
    if (!text.trim()) return
    try {
      await api(`/admin/projects/${project.id}/comments`, { body: { target_type: "project", body: text.trim() } })
      setText(""); msgs.reload()
    } catch (e) { toast.error((e as Error).message) }
  }
  return (
    <div className="flex flex-col gap-6">
      <CrudSection<R> projectId={project.id} resource="members" canManage={canManage} noun="membre" title="Équipe du projet"
        description="Rôles et responsabilités de chacun."
        fields={[
          { name: "name", label: "Nom", required: true },
          { name: "role", label: "Rôle dans le projet", required: true, half: true },
          { name: "user_id", label: "Compte console", type: "select", lookup: "people", half: true },
          { name: "responsibilities", label: "Responsabilités", type: "textarea" },
          { name: "contact", label: "Contact" },
        ]}
        columns={[
          { header: "Nom", cell: (r) => <span className="font-medium">{r.name}</span> },
          { header: "Rôle", cell: (r) => r.role },
          { header: "Responsabilités", cell: (r) => <span className="line-clamp-2 max-w-md">{sp(r.responsibilities)}</span> },
          { header: "Contact", cell: (r) => sp(r.contact) },
        ]} />
      <section className="flex flex-col gap-3">
        <h2 className="text-base font-semibold">Communications</h2>
        <p className="text-sm text-muted-foreground">Fil d&apos;échanges de l&apos;équipe du projet.</p>
        {canManage && (
          <div className="flex gap-2">
            <Input value={text} placeholder="Écrire un message à l'équipe…" onChange={(e) => setText(e.target.value)}
              onKeyDown={(e) => e.key === "Enter" && send()} />
            <Button onClick={send} disabled={!text.trim()}>Envoyer</Button>
          </div>
        )}
        <div className="flex flex-col gap-2">
          {(msgs.data?.items ?? []).length === 0 && <p className="text-sm text-muted-foreground">Aucun message.</p>}
          {[...(msgs.data?.items ?? [])].reverse().map((c) => (
            <div key={c.id} className="rounded-md border p-3 text-sm">
              <div className="text-xs text-muted-foreground">{c.author_id_name ?? "—"} · {when(c.created_at)}</div>
              <div className="whitespace-pre-wrap">{c.body}</div>
            </div>
          ))}
        </div>
      </section>
    </div>
  )
}

// ── 11. Achats ─────────────────────────────────────────────────────────
export function PurchasesSection({ project, canManage }: SectionProps) {
  const sup = useApi<{ items: R[] }>(`/admin/projects/${project.id}/stakeholders?kind=supplier`)
  const [status, setStatus] = React.useState("")
  return (
    <CrudSection<R> projectId={project.id} resource="purchases" canManage={canManage} noun="achat" title="Achats et approvisionnements"
      description="De la demande à la réception : consultations, devis, commandes. Les fournisseurs viennent des parties prenantes."
      query={status ? `status=${status}` : undefined} defaults={{ status: "request" }}
      lookups={{ sup: (sup.data?.items ?? []).map((s) => [String(s.id), s.name]) }}
      toolbarExtra={<FilterSelect value={status} onChange={setStatus} options={PURCHASE_STATUS} placeholder="Tous statuts" />}
      fields={[
        { name: "title", label: "Objet de l'achat", required: true },
        { name: "reference", label: "Référence", half: true },
        { name: "status", label: "Statut", type: "select", options: PURCHASE_STATUS, required: true, half: true },
        { name: "supplier_id", label: "Fournisseur (parties prenantes)", type: "select", lookup: "sup", half: true },
        { name: "supplier_name", label: "Ou nom du fournisseur", half: true },
        { name: "amount", label: "Montant (FCFA)", type: "number", half: true, hint: "Visible avec la permission budget." },
        { name: "requested_at", label: "Demandé le", type: "date", half: true },
        { name: "expected_at", label: "Livraison attendue", type: "date", half: true },
        { name: "received_at", label: "Reçu le", type: "date", half: true },
        { name: "notes", label: "Notes", type: "textarea" },
      ]}
      columns={[
        { header: "Achat", cell: (r) => <div><div className="font-medium">{r.title}</div><div className="text-xs text-muted-foreground">{r.reference ?? ""}</div></div> },
        { header: "Statut", cell: (r) => <Pill opts={PURCHASE_STATUS} value={r.status} /> },
        { header: "Fournisseur", cell: (r) => sp(r.supplier_name) },
        { header: "Montant", className: "text-right tabular-nums", cell: (r) => (r.amount == null ? "—" : money(r.amount, r.currency)) },
        { header: "Attendu", cell: (r) => day(r.expected_at) },
        { header: "Reçu", cell: (r) => day(r.received_at) },
      ]} />
  )
}

// ── 12. Documents ──────────────────────────────────────────────────────
const API_BASE = (process.env.NEXT_PUBLIC_API_BASE ?? "") + "/api/v1"

export function DocumentsSection({ project, canManage }: SectionProps) {
  const [type, setType] = React.useState("")
  const [mediaId, setMediaId] = React.useState<number | null>(null)
  const [uploading, setUploading] = React.useState(false)
  async function upload(file: File, setMedia: (id: number) => void) {
    setUploading(true)
    try {
      const form = new FormData()
      form.append("message_type", "DOCUMENT")
      form.append("file", file)
      const response = await fetch(API_BASE + "/media/upload", { method: "POST", headers: { Authorization: `Bearer ${getToken() ?? ""}` }, body: form })
      if (!response.ok) throw new Error((await response.json().catch(() => ({}))).detail ?? `Erreur ${response.status}`)
      const media = (await response.json()) as { id: number }
      setMedia(media.id)
      toast.success("Fichier téléversé : enregistre le document pour le rattacher")
    } catch (e) { toast.error((e as Error).message) } finally { setUploading(false) }
  }
  return (
    <CrudSection<R> projectId={project.id} resource="documents" canManage={canManage} noun="document" title="Documents"
      description="Types, versions et pièces justificatives : un lien ou un fichier téléversé (stockage de médias de Pokou)."
      query={type ? `doc_type=${type}` : undefined} defaults={{ doc_type: "other" }}
      toolbarExtra={<FilterSelect value={type} onChange={setType} options={DOC_TYPE} placeholder="Tous types" />}
      fields={[
        { name: "title", label: "Titre", required: true },
        { name: "doc_type", label: "Type", type: "select", options: DOC_TYPE, required: true, half: true },
        { name: "version", label: "Version", half: true, placeholder: "v1.0" },
        { name: "url", label: "Lien (https://…)", hint: "Ou téléverse un fichier ci-dessous." },
        { name: "media_id", label: "Identifiant du fichier téléversé", type: "number", half: true },
        { name: "notes", label: "Notes", type: "textarea" },
      ]}
      dialogExtra={() => (
        <div className="grid gap-1.5 rounded-md border border-dashed p-3">
          <span className="text-sm font-medium">Téléverser un fichier</span>
          <Input type="file" disabled={uploading} onChange={(e) => { const f = e.target.files?.[0]; if (f) upload(f, (id) => {
            const el = document.getElementById("f-media_id") as HTMLInputElement | null
            if (el) {
              const set = Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, "value")?.set
              set?.call(el, String(id)); el.dispatchEvent(new Event("input", { bubbles: true }))
            }
            setMediaId(id)
          }) }} />
          {mediaId && <span className="text-xs text-muted-foreground">Fichier n° {mediaId} prêt.</span>}
        </div>
      )}
      columns={[
        { header: "Document", cell: (r) => <div><div className="font-medium">{r.title}</div><div className="text-xs text-muted-foreground">{r.version ?? ""}</div></div> },
        { header: "Type", cell: (r) => label(DOC_TYPE, r.doc_type) },
        { header: "Ajouté par", cell: (r) => sp(r.uploaded_by_name) },
        { header: "Mis à jour", cell: (r) => when(r.updated_at) },
        { header: "Pièce", cell: (r) => r.media_id
          ? <Button size="sm" variant="outline" onClick={(e) => { e.stopPropagation(); openMedia(r.media_id).catch((x) => toast.error(x.message)) }}><IconDownload />Fichier</Button>
          : r.url ? <a href={r.url} target="_blank" rel="noreferrer" className="text-primary underline" onClick={(e) => e.stopPropagation()}>Lien</a> : "—" },
      ]} />
  )
}

// ── 13. Réunions et décisions ──────────────────────────────────────────
export function MeetingsSection({ project, canManage }: SectionProps) {
  const meetings = useApi<{ items: R[] }>(`/admin/projects/${project.id}/meetings`)
  const mOpts: Opt[] = (meetings.data?.items ?? []).map((m) => [String(m.id), `${m.title} (${day(m.held_at)})`])
  const mName = new Map(mOpts)
  const [kind, setKind] = React.useState("")
  return (
    <div className="flex flex-col gap-6">
      <CrudSection<R> projectId={project.id} resource="meetings" canManage={canManage} noun="réunion" title="Réunions"
        description="Ordre du jour et compte rendu de chaque réunion." onChange={meetings.reload} defaults={{ status: "planned" }}
        fields={[
          { name: "title", label: "Titre", required: true },
          { name: "held_at", label: "Date et heure", type: "datetime", required: true, half: true },
          { name: "location", label: "Lieu", half: true },
          { name: "status", label: "État", type: "select", options: MEETING_STATUS, required: true, half: true },
          { name: "agenda", label: "Ordre du jour", type: "textarea" },
          { name: "minutes", label: "Compte rendu", type: "textarea" },
        ]}
        columns={[
          { header: "Réunion", cell: (r) => <span className="font-medium">{r.title}</span> },
          { header: "Quand", cell: (r) => when(r.held_at) },
          { header: "Lieu", cell: (r) => sp(r.location) },
          { header: "État", cell: (r) => <Pill opts={MEETING_STATUS} value={r.status} /> },
        ]} />
      <CrudSection<R> projectId={project.id} resource="meeting-items" canManage={canManage} noun="décision ou action"
        title="Décisions et actions de suivi" description="Ce qui a été décidé et ce qui reste à faire, avec un responsable et une échéance."
        query={kind ? `kind=${kind}` : undefined} lookups={{ meetings: mOpts }} defaults={{ kind: "action", status: "open" }}
        toolbarExtra={<FilterSelect value={kind} onChange={setKind} options={ITEM_KIND} placeholder="Décisions et actions" />}
        fields={[
          { name: "kind", label: "Nature", type: "select", options: ITEM_KIND, required: true, half: true },
          { name: "meeting_id", label: "Réunion", type: "select", lookup: "meetings", half: true },
          { name: "text", label: "Texte", type: "textarea", required: true },
          { name: "owner_id", label: "Responsable", type: "select", lookup: "people", half: true },
          { name: "due_date", label: "Échéance", type: "date", half: true },
          { name: "status", label: "État", type: "select", options: ITEM_STATUS, required: true, half: true },
        ]}
        columns={[
          { header: "Nature", cell: (r) => <Badge variant="outline">{label(ITEM_KIND, r.kind)}</Badge> },
          { header: "Texte", cell: (r) => <span className="line-clamp-2 max-w-md">{r.text}</span> },
          { header: "Réunion", cell: (r) => mName.get(String(r.meeting_id)) ?? "—" },
          { header: "Responsable", cell: (r) => sp(r.owner_id_name) },
          { header: "Échéance", cell: (r) => day(r.due_date) },
          { header: "État", cell: (r) => <Pill opts={ITEM_STATUS} value={r.status} /> },
        ]} />
    </div>
  )
}
