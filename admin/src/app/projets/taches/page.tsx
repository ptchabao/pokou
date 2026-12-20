"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { TasksSection } from "@/components/projects/sections"

export default function Page() {
  return <ProjectPage title="Tâches et activités">{(c) => <TasksSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
