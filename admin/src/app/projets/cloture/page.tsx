"use client"

import { ClosureSection } from "@/components/projects/sections-control"
import { ProjectPage } from "@/components/projects/project-page"

export default function Page() {
  return (
    <ProjectPage title="Clôture et capitalisation">
      {(c) => <ClosureSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} reload={c.reload} />}
    </ProjectPage>
  )
}
