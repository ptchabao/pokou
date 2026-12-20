"use client"

import * as React from "react"
import { IconPlus } from "@tabler/icons-react"
import { useRouter } from "next/navigation"

import { ProjectDialog, STUDY_FIELDS } from "@/components/projects/project-dialog"
import { ProjectPage } from "@/components/projects/project-page"
import { Lifecycle, ProjectFieldsForm } from "@/components/projects/sections-project"
import { Button } from "@/components/ui/button"
import { useAuth } from "@/lib/auth"

export default function Page() {
  const { can } = useAuth()
  const router = useRouter()
  const [creating, setCreating] = React.useState(false)
  return (
    <>
      <ProjectPage title="Identification et étude" filter={(p) => ["idea", "study"].includes(p.status)}
        actions={can("projects.manage") && <Button size="sm" onClick={() => setCreating(true)}><IconPlus />Nouvelle idée</Button>}>
        {(c) => (
          <div className="flex flex-col gap-6">
            <p className="text-sm text-muted-foreground">
              Besoins, opportunités, faisabilité et pertinence des idées de projet. Une idée étudiée passe en cadrage depuis la barre d&apos;état.
            </p>
            <Lifecycle project={c.project} canManage={c.canManage} canFinance={c.canFinance} reload={c.reload} />
            <ProjectFieldsForm project={c.project} canManage={c.canManage} canFinance={c.canFinance} reload={c.reload} fields={STUDY_FIELDS}
              title="Étude d'opportunité" description="Le besoin à couvrir, l'opportunité, la faisabilité technique et financière, et une note de pertinence de 0 à 100." />
          </div>
        )}
      </ProjectPage>
      <ProjectDialog open={creating} project={null} onClose={() => setCreating(false)}
        onSaved={() => { setCreating(false); router.refresh(); location.reload() }} />
    </>
  )
}
