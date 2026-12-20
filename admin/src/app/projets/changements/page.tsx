"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { ChangesSection } from "@/components/projects/sections-control"

export default function Page() {
  return <ProjectPage title="Changements et validations">{(c) => <ChangesSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
