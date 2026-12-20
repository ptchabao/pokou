"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { TrackingSection } from "@/components/projects/sections-control"

export default function Page() {
  return <ProjectPage title="Suivi et contrôle">{(c) => <TrackingSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
