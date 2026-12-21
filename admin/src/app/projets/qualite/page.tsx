"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { QualitySection } from "@/components/projects/sections-control"

export default function Page() {
  return <ProjectPage title="Qualité">{(c) => <QualitySection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
