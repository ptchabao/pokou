"use client"

import { ProjectPage } from "@/components/projects/project-page"
import { TeamSection } from "@/components/projects/sections"

export default function Page() {
  return <ProjectPage title="Équipes et collaboration">{(c) => <TeamSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />}</ProjectPage>
}
