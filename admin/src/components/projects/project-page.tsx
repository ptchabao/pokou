"use client"

import * as React from "react"
import Link from "next/link"

import { ConsoleShell } from "@/components/console-shell"
import { Badge } from "@/components/ui/badge"
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select"
import { useApi, useAuth } from "@/lib/auth"
import { STATUS, label, type Project } from "@/lib/projects"

const KEY = "pokou_project_id"

/** Projet choisi : l'adresse (« ?p=3 ») d'abord, puis le dernier choix. */
function useSelectedId(): [number | null, (id: number) => void] {
  const [id, setId] = React.useState<number | null>(null)
  React.useEffect(() => {
    const fromUrl = Number(new URLSearchParams(window.location.search).get("p"))
    if (fromUrl) { setId(fromUrl); return }
    try { const s = Number(localStorage.getItem(KEY)); if (s) setId(s) } catch { /* ignoré */ }
  }, [])
  return [id, (v) => {
    setId(v)
    try { localStorage.setItem(KEY, String(v)) } catch { /* ignoré */ }
    const u = new URL(window.location.href)
    u.searchParams.set("p", String(v))
    window.history.replaceState(null, "", u.toString())
  }]
}

export type ProjectCtx = { project: Project; projects: Project[]; reload: () => void; canManage: boolean; canFinance: boolean }

/** Coquille d'une page qui dépend d'un projet : sélecteur de projet en tête. */
export function ProjectPage({
  title, children, filter, actions,
}: {
  title: string
  children: (ctx: ProjectCtx) => React.ReactNode
  /** Ne propose que certains projets (ex. ceux qui sont à l'étude). */
  filter?: (p: Project) => boolean
  actions?: React.ReactNode
}) {
  const { can } = useAuth()
  const list = useApi<{ items: Project[] }>("/admin/projects")
  const [selected, select] = useSelectedId()
  const all = list.data?.items ?? []
  const projects = filter ? all.filter(filter) : all
  const project = projects.find((p) => p.id === selected) ?? projects[0] ?? null
  return (
    <ConsoleShell title={title} permission="projects.view" actions={actions}>
      {list.error && <p className="text-sm text-destructive">{list.error}</p>}
      {list.data && projects.length === 0 && (
        <div className="rounded-lg border border-dashed p-8 text-center text-sm text-muted-foreground">
          Aucun projet pour cette page. <Link href="/projets/" className="text-primary underline">Aller au portefeuille</Link> pour en créer un.
        </div>
      )}
      {project && (
        <>
          <div className="flex flex-wrap items-center gap-3 rounded-lg border bg-card p-3">
            <span className="text-sm font-medium text-muted-foreground">Projet</span>
            <Select value={String(project.id)} onValueChange={(v) => select(Number(v))}>
              <SelectTrigger className="w-full max-w-md"><SelectValue /></SelectTrigger>
              <SelectContent>
                {projects.map((p) => <SelectItem key={p.id} value={String(p.id)}>{p.code} · {p.name}</SelectItem>)}
              </SelectContent>
            </Select>
            <Badge variant="outline">{label(STATUS, project.status)}</Badge>
            <Link href={`/projets/fiche/?id=${project.id}`} className="ml-auto text-sm text-primary underline">Fiche du projet</Link>
          </div>
          {children({ project, projects, reload: list.reload, canManage: can("projects.manage"), canFinance: can("projects.finance") })}
        </>
      )}
    </ConsoleShell>
  )
}
