"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { ResourcesSection } from "@/components/projects/sections"

export default function Page() {
  return <ProjectPage title="Ressources">{(c) => <ResourcesSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
