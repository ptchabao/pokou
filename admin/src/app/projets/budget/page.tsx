"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { BudgetSection } from "@/components/projects/sections"

export default function Page() {
  return <ProjectPage title="Budget et finances">{(c) => <BudgetSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
