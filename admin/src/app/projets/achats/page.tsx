"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { PurchasesSection } from "@/components/projects/sections"

export default function Page() {
  return <ProjectPage title="Achats et approvisionnements">{(c) => <PurchasesSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
