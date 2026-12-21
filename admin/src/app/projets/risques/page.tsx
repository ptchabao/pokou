"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { RisksSection } from "@/components/projects/sections-control"

export default function Page() {
  return <ProjectPage title="Risques">{(c) => <RisksSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
