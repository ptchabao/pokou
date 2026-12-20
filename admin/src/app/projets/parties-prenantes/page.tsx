"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { StakeholdersSection } from "@/components/projects/sections"

export default function Page() {
  return <ProjectPage title="Parties prenantes">{(c) => <StakeholdersSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
