"use client"

import * as React from "react"
import { IconEdit, IconTrash } from "@tabler/icons-react"
import { useRouter } from "next/navigation"
import { toast } from "sonner"

import { ConsoleShell } from "@/components/console-shell"
import { Gantt, type GanttData } from "@/components/projects/gantt"
import { ProjectDialog } from "@/components/projects/project-dialog"
import { BudgetSection, DocumentsSection, StakeholdersSection, TasksSection, TeamSection } from "@/components/projects/sections"
import { ChangesSection, DeliverablesSection, RisksSection, TrackingSection } from "@/components/projects/sections-control"
import { Lifecycle, ProjectSummary } from "@/components/projects/sections-project"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Progress } from "@/components/ui/progress"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { api } from "@/lib/api"
import { useApi, useAuth } from "@/lib/auth"
import { PRIORITY, STATUS, label, type Project } from "@/lib/projects"

const COUNT_LABELS: Record<string, string> = {
  wbs: "Éléments de WBS", dependencies: "Dépendances", milestones: "Jalons", resources: "Ressources", assignments: "Affectations",
  budget: "Lignes de budget", stakeholders: "Parties prenantes", members: "Membres", comments: "Commentaires", purchases: "Achats",
  documents: "Documents", meetings: "Réunions", "meeting-items": "Décisions et actions", risks: "Risques", indicators: "Indicateurs",
  measurements: "Mesures", quality: "Éléments qualité", changes: "Changements", deliverables: "Livrables",
}

const TEXTS: [keyof Project, string][] = [
  ["description", "Description"], ["need", "Besoin"], ["opportunity", "Opportunité"], ["feasibility", "Faisabilité"],
  ["objectives", "Objectifs"], ["scope", "Périmètre"], ["expected_results", "Résultats attendus"],
  ["beneficiaries", "Bénéficiaires"], ["constraints", "Contraintes"],
]

export default function ProjectFichePage() {
  const { can } = useAuth()
  const router = useRouter()
  const [id, setId] = React.useState<number | null>(null)
  React.useEffect(() => { setId(Number(new URLSearchParams(window.location.search).get("id")) || 0) }, [])
  const detail = useApi<Project>(id ? `/admin/projects/${id}` : null)
  const gantt = useApi<GanttData>(id ? `/admin/projects/${id}/gantt` : null)
  const [editing, setEditing] = React.useState(false)
  const p = detail.data
  const manage = can("projects.manage")
  const finance = can("projects.finance")
  async function remove() {
    if (!p || !confirm(`Supprimer le projet « ${p.name} » et tout son contenu ? Cette action est irréversible.`)) return
    try { await api(`/admin/projects/${p.id}`, { method: "DELETE" }); toast.success("Projet supprimé"); router.push("/projets/") }
    catch (e) { toast.error((e as Error).message) }
  }
  const props = p ? { project: p, canManage: manage, canFinance: finance } : null
  return (
    <ConsoleShell title={p ? p.name : "Fiche projet"} permission="projects.view"
      actions={p && manage && (
        <>
          <Button size="sm" variant="outline" onClick={() => setEditing(true)}><IconEdit />Modifier</Button>
          <Button size="sm" variant="outline" onClick={remove}><IconTrash />Supprimer</Button>
        </>
      )}>
      {id === 0 && <p className="text-sm text-muted-foreground">Aucun projet choisi. Ouvre une fiche depuis le portefeuille.</p>}
      {detail.error && <p className="text-sm text-destructive">{detail.error}</p>}
      {p && props && (
        <>
          <div className="flex flex-wrap items-center gap-3">
            <Badge variant="outline">{p.code}</Badge>
            <Badge>{label(STATUS, p.status)}</Badge>
            <Badge variant="secondary">Priorité {label(PRIORITY, p.priority).toLowerCase()}</Badge>
            <div className="flex w-56 items-center gap-2"><Progress value={p.progress} className="h-2" /><span className="text-sm whitespace-nowrap tabular-nums">{p.progress} %</span></div>
          </div>
          <Tabs defaultValue="synthese">
            <TabsList className="flex-wrap h-auto">
              <TabsTrigger value="synthese">Synthèse</TabsTrigger>
              <TabsTrigger value="planning">Planning</TabsTrigger>
              <TabsTrigger value="taches">Tâches</TabsTrigger>
              <TabsTrigger value="equipe">Équipe</TabsTrigger>
              {finance && <TabsTrigger value="budget">Budget</TabsTrigger>}
              <TabsTrigger value="risques">Risques</TabsTrigger>
              <TabsTrigger value="suivi">Suivi</TabsTrigger>
              <TabsTrigger value="changements">Changements</TabsTrigger>
              <TabsTrigger value="livrables">Livrables</TabsTrigger>
              <TabsTrigger value="documents">Documents</TabsTrigger>
              <TabsTrigger value="parties">Parties prenantes</TabsTrigger>
            </TabsList>
            <TabsContent value="synthese" className="mt-4 flex flex-col gap-5">
              <Lifecycle {...props} reload={detail.reload} />
              <ProjectSummary project={p} canFinance={finance} />
              <div className="grid gap-4 @4xl/main:grid-cols-2">
                {TEXTS.filter(([k]) => p[k]).map(([k, l]) => (
                  <div key={k} className="rounded-lg border p-3"><div className="mb-1 text-xs font-semibold text-muted-foreground uppercase">{l}</div><p className="text-sm whitespace-pre-wrap">{String(p[k])}</p></div>
                ))}
              </div>
              {p.counts && (
                <div className="flex flex-wrap gap-2 text-xs text-muted-foreground">
                  {Object.entries(p.counts).filter(([, n]) => n > 0).map(([k, n]) => <Badge key={k} variant="outline">{COUNT_LABELS[k] ?? k} : {n}</Badge>)}
                </div>
              )}
            </TabsContent>
            <TabsContent value="planning" className="mt-4">{gantt.data && <Gantt data={gantt.data} />}</TabsContent>
            <TabsContent value="taches" className="mt-4"><TasksSection {...props} /></TabsContent>
            <TabsContent value="equipe" className="mt-4"><TeamSection {...props} /></TabsContent>
            {finance && <TabsContent value="budget" className="mt-4"><BudgetSection {...props} /></TabsContent>}
            <TabsContent value="risques" className="mt-4"><RisksSection {...props} /></TabsContent>
            <TabsContent value="suivi" className="mt-4"><TrackingSection {...props} /></TabsContent>
            <TabsContent value="changements" className="mt-4"><ChangesSection {...props} /></TabsContent>
            <TabsContent value="livrables" className="mt-4"><DeliverablesSection {...props} /></TabsContent>
            <TabsContent value="documents" className="mt-4"><DocumentsSection {...props} /></TabsContent>
            <TabsContent value="parties" className="mt-4"><StakeholdersSection {...props} /></TabsContent>
          </Tabs>
          <ProjectDialog open={editing} project={p} onClose={() => setEditing(false)} onSaved={() => { setEditing(false); detail.reload(); gantt.reload() }} />
        </>
      )}
    </ConsoleShell>
  )
}
