"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { MeetingsSection } from "@/components/projects/sections"

export default function Page() {
  return <ProjectPage title="Réunions et décisions">{(c) => <MeetingsSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
