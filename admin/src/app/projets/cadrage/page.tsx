"use client"

import Link from "next/link"

import { FRAMING_FIELDS } from "@/components/projects/project-dialog"
import { ProjectPage } from "@/components/projects/project-page"
import { Lifecycle, ProjectFieldsForm, ProjectSummary } from "@/components/projects/sections-project"
import { StakeholdersSection } from "@/components/projects/sections"

export default function Page() {
  return (
    <ProjectPage title="Cadrage et définition">
      {(c) => (
        <div className="flex flex-col gap-6">
          <Lifecycle project={c.project} canManage={c.canManage} canFinance={c.canFinance} reload={c.reload} />
          <ProjectSummary project={c.project} canFinance={c.canFinance} />
          <ProjectFieldsForm project={c.project} canManage={c.canManage} canFinance={c.canFinance} reload={c.reload} fields={FRAMING_FIELDS}
            title="Cadrage" description="Objectifs, périmètre, résultats attendus, bénéficiaires et contraintes. Les parties prenantes se gèrent ci-dessous." />
          <StakeholdersSection project={c.project} canManage={c.canManage} canFinance={c.canFinance} />
          <p className="text-sm text-muted-foreground">Pour le détail des échéances, voir <Link className="text-primary underline" href="/projets/planification/">la planification</Link>.</p>
        </div>
      )}
    </ProjectPage>
  )
}
