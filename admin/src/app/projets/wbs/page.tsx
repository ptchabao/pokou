"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { WbsSection } from "@/components/projects/sections"

export default function Page() {
  return <ProjectPage title="Structuration (WBS)">{(c) => <WbsSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
