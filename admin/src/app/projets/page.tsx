"use client"

import * as React from "react"
import Link from "next/link"
import { IconAlertTriangle, IconBriefcase, IconCash, IconFlag, IconPlayerPlay, IconPlus, IconTrendingUp } from "@tabler/icons-react"

import { ConsoleShell } from "@/components/console-shell"
import { FilterSelect } from "@/components/projects/filter-select"
import { ProjectDialog } from "@/components/projects/project-dialog"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Progress } from "@/components/ui/progress"
import { ActivityList, ChartCard, ProgressRow, SolidWidget } from "@/components/widgets"
import { fcfa } from "@/lib/api"
import { useApi, useAuth } from "@/lib/auth"
import { AUDIT_ACTIONS } from "@/lib/audit-labels"
import { PRIORITY, STATUS, day, label, type Project } from "@/lib/projects"
import { useRouter } from "next/navigation"

type Dashboard = {
  total: number; by_status: Record<string, number>; by_priority: Record<string, number>
  by_category: { category: string; count: number }[]; running: number; avg_progress: number | null
  late: { id: number; code: string; name: string; end_date: string }[]; critical_risks: number
  upcoming_milestones: { id: number; project_id: number; project: string; name: string; due_date: string }[]
  budget_total: number | null; can_see_finance: boolean
  activity: { id: number; action: string; project_id: number; at: string; resource: string | null }[]
}
type Facets = { categories: string[]; portfolios: string[]; programs: string[] }

const PRIORITY_TONE: Record<string, "default" | "outline" | "destructive" | "secondary"> = {
  low: "outline", normal: "secondary", high: "default", critical: "destructive",
}

export default function PortfolioPage() {
  const { can } = useAuth()
  const router = useRouter()
  const [f, setF] = React.useState({ status: "", priority: "", category: "", portfolio: "", program: "" })
  const qs = Object.entries(f).filter(([, v]) => v).map(([k, v]) => `${k}=${encodeURIComponent(v)}`).join("&")
  const list = useApi<{ items: Project[]; facets: Facets }>(`/admin/projects${qs ? "?" + qs : ""}`)
  const dash = useApi<Dashboard>("/admin/projects/portfolio/dashboard")
  const [creating, setCreating] = React.useState(false)
  const d = dash.data
  const total = d?.total ?? 0
  const facets = list.data?.facets
  const set = (k: keyof typeof f) => (v: string) => setF((s) => ({ ...s, [k]: v }))
  return (
    <ConsoleShell title="Portefeuille de projets" permission="projects.view"
      actions={can("projects.manage") && <Button size="sm" onClick={() => setCreating(true)}><IconPlus />Nouveau projet</Button>}>
      <p className="text-sm text-muted-foreground">
        Tous les projets au même endroit : classés par portefeuille, programme et catégorie, priorisés, avec leur état global.
      </p>
      {dash.error && <p className="text-sm text-destructive">{dash.error}</p>}
      <div className="grid grid-cols-1 gap-4 @xl/main:grid-cols-2 @5xl/main:grid-cols-4">
        <SolidWidget label="Projets" icon={IconBriefcase} tone="primary" value={d ? String(d.total) : "…"}
          hint={d ? `${d.by_status.idea + d.by_status.study + d.by_status.framing} en amont, ${d.by_status.closed} clôturés` : undefined} />
        <SolidWidget label="En cours" icon={IconPlayerPlay} tone="success" value={d ? String(d.running) : "…"}
          hint={d?.avg_progress != null ? `Avancement moyen ${d.avg_progress} %` : "Aucun projet en cours"} />
        <SolidWidget label="Risques critiques ouverts" icon={IconAlertTriangle} tone={d && d.critical_risks > 0 ? "danger" : "muted"}
          value={d ? String(d.critical_risks) : "…"} hint="Criticité de 15 à 25 sur 25" />
        {d?.can_see_finance ? (
          <SolidWidget label="Budget cumulé" icon={IconCash} tone="gold" value={d.budget_total != null ? fcfa(d.budget_total) : "…"}
            hint="Projets non abandonnés" />
        ) : (
          <SolidWidget label="Échéances dépassées" icon={IconFlag} tone={d && d.late.length > 0 ? "danger" : "muted"}
            value={d ? String(d.late.length) : "…"} hint="Projets au-delà de leur date de fin" />
        )}
      </div>
      <div className="grid gap-4 @4xl/main:grid-cols-3">
        <ChartCard title="Répartition par état" description="Cycle de vie des projets">
          <div className="grid gap-3">
            {STATUS.map(([k, l]) => <ProgressRow key={k} label={l} value={d?.by_status[k] ?? 0} total={total} />)}
          </div>
        </ChartCard>
        <ChartCard title="Priorités et catégories">
          <div className="grid gap-3">
            {PRIORITY.map(([k, l]) => <ProgressRow key={k} label={`Priorité ${l.toLowerCase()}`} value={d?.by_priority[k] ?? 0} total={total} />)}
            <div className="border-t pt-3" />
            {(d?.by_category ?? []).slice(0, 5).map((c) => <ProgressRow key={c.category} label={c.category} value={c.count} total={total} />)}
          </div>
        </ChartCard>
        <ChartCard title="À surveiller" description="Échéances et activité récente"
          action={<IconTrendingUp className="size-5 text-muted-foreground" />}>
          {d && d.late.length === 0 && d.upcoming_milestones.length === 0 && d.activity.length === 0 && (
            <p className="text-sm text-muted-foreground">Rien à signaler.</p>
          )}
          <ActivityList items={[
            ...(d?.late ?? []).map((p) => ({ key: `l${p.id}`, tone: "danger" as const, title: `${p.code} en retard`, meta: `Fin prévue le ${day(p.end_date)}` })),
            ...(d?.upcoming_milestones ?? []).map((m) => ({ key: `m${m.id}`, tone: "gold" as const, title: m.name, meta: `${m.project} · ${day(m.due_date)}` })),
            ...(d?.activity ?? []).slice(0, 4).map((a) => ({ key: `a${a.id}`, tone: "info" as const, title: AUDIT_ACTIONS[a.action] ?? a.action, meta: `Projet n° ${a.project_id}` })),
          ]} />
        </ChartCard>
      </div>
      {list.error && <p className="text-sm text-destructive">{list.error}</p>}
      <SimpleTable
        rows={list.data?.items ?? null}
        empty="Aucun projet. Crée le premier avec « Nouveau projet »." illustration="team_work"
        searchPlaceholder="Rechercher un projet ou un code…"
        onRowClick={(p) => router.push(`/projets/fiche/?id=${p.id}`)}
        toolbar={
          <>
            <FilterSelect value={f.status} onChange={set("status")} options={STATUS} placeholder="Tous les états" />
            <FilterSelect value={f.priority} onChange={set("priority")} options={PRIORITY} placeholder="Toutes priorités" />
            <FilterSelect value={f.category} onChange={set("category")} options={(facets?.categories ?? []).map((c) => [c, c])} placeholder="Toutes catégories" />
            <FilterSelect value={f.portfolio} onChange={set("portfolio")} options={(facets?.portfolios ?? []).map((c) => [c, c])} placeholder="Tous portefeuilles" />
            <FilterSelect value={f.program} onChange={set("program")} options={(facets?.programs ?? []).map((c) => [c, c])} placeholder="Tous programmes" />
          </>
        }
        columns={[
          { header: "Projet", sortValue: (p) => p.code, cell: (p) => (
            <div><div className="font-medium">{p.name}</div><div className="text-xs text-muted-foreground">{p.code}</div></div>
          ) },
          { header: "Portefeuille", sortValue: (p) => p.portfolio, cell: (p) => (
            <div><div>{p.portfolio ?? "—"}</div><div className="text-xs text-muted-foreground">{p.program ?? ""}</div></div>
          ) },
          { header: "Catégorie", sortValue: (p) => p.category, cell: (p) => p.category ?? "—" },
          { header: "Priorité", sortValue: (p) => PRIORITY.findIndex(([k]) => k === p.priority), cell: (p) => <Badge variant={PRIORITY_TONE[p.priority]}>{label(PRIORITY, p.priority)}</Badge> },
          { header: "État", sortValue: (p) => STATUS.findIndex(([k]) => k === p.status), cell: (p) => <Badge variant="outline">{label(STATUS, p.status)}</Badge> },
          { header: "Responsable", cell: (p) => p.manager_id_name ?? "—" },
          { header: "Échéance", sortValue: (p) => p.end_date, cell: (p) => day(p.end_date) },
          { header: "Avancement", className: "w-36", sortValue: (p) => p.progress, cell: (p) => (
            <div className="flex items-center gap-2"><Progress value={p.progress} className="h-2" /><span className="text-xs tabular-nums">{p.progress} %</span></div>
          ) },
          { header: "", cell: (p) => <Link href={`/projets/fiche/?id=${p.id}`} className="text-xs text-primary underline" onClick={(e) => e.stopPropagation()}>Fiche</Link> },
        ]}
      />
      <ProjectDialog open={creating} project={null} onClose={() => setCreating(false)}
        onSaved={(p) => { setCreating(false); router.push(`/projets/fiche/?id=${p.id}`) }} />
    </ConsoleShell>
  )
}
