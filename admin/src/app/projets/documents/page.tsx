"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { DocumentsSection } from "@/components/projects/sections"

export default function Page() {
  return <ProjectPage title="Documents">{(c) => <DocumentsSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
