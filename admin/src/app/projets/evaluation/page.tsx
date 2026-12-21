"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { EvaluationSection } from "@/components/projects/sections-control"

export default function Page() {
  return <ProjectPage title="Évaluation et impact">{(c) => <EvaluationSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
