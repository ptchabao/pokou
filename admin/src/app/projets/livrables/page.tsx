"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { DeliverablesSection } from "@/components/projects/sections-control"

export default function Page() {
  return <ProjectPage title="Livrables et résultats">{(c) => <DeliverablesSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
