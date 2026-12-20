"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { PlanningSection } from "@/components/projects/sections"

export default function Page() {
  return <ProjectPage title="Planification et calendrier">{(c) => <PlanningSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
