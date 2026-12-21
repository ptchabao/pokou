"use client"

import * as React from "react"
import { IconAlertTriangle, IconInfoCircle, IconLock } from "@tabler/icons-react"

import { AccPage, Btn, ErrorNote, FyPicker, Num, P, StatusPill, call, useFy, useMeta, xof } from "@/components/accounting/acc"
import { ReasonDialog } from "@/components/reason-dialog"
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { useApi, useAuth } from "@/lib/auth"

type Checks = { fiscal_year: { id: number; label: string; status: string }; issues: { level: string; message: string }[]; provisional_result: number }

export default function ClosingPage() {
  const { can } = useAuth()
  const meta = useMeta()
  const [fy, setFy] = useFy(meta.data)
  const checks = useApi<Checks>(fy ? `${P}/closing/${fy}/checks` : null)
  const [ask, setAsk] = React.useState(false)
  const c = checks.data
  const blocking = c?.issues.some((i) => i.level === "blocking")
  return (
    <AccPage title="Clôtures" actions={<FyPicker meta={meta.data} value={fy} onChange={setFy} />}>
      <ErrorNote error={checks.error} />
      {c && (
        <Card>
          <CardHeader><CardTitle className="flex items-center gap-2">Exercice {c.fiscal_year.label} <StatusPill status={c.fiscal_year.status} /></CardTitle>
            <CardDescription>La clôture détermine le résultat (classes 6, 7 et 8 soldées vers 131 ou 139), crée l&apos;exercice suivant, y reporte les à-nouveaux (classes 1 à 5, tiers par tiers) et verrouille toutes les périodes. Elle est irréversible.</CardDescription></CardHeader>
          <CardContent className="grid gap-4">
            <div className="text-sm">Résultat {c.fiscal_year.status === "OPEN" ? "provisoire" : "de l'exercice"} : <Num className="text-lg font-semibold">{xof(c.provisional_result)} FCFA</Num></div>
            {c.fiscal_year.status === "OPEN" ? (
              <>
                <div className="grid gap-2">
                  {c.issues.length === 0 && <p className="text-sm text-success">Aucun point de contrôle ouvert.</p>}
                  {c.issues.map((i) => (
                    <div key={i.message} className={`flex items-center gap-2 rounded-md border p-2 text-sm ${i.level === "blocking" ? "border-destructive/50 text-destructive" : ""}`}>
                      {i.level === "blocking" ? <IconAlertTriangle className="size-4" /> : <IconInfoCircle className="size-4" />}{i.message}{i.level === "blocking" && " — bloque la clôture"}</div>))}
                </div>
                {can("accounting.close") ? <div><Btn disabled={blocking} onClick={() => setAsk(true)}><IconLock className="size-4" />Clôturer l&apos;exercice</Btn></div>
                  : <p className="text-xs text-muted-foreground">La permission « clôtures » est requise pour clôturer.</p>}
              </>
            ) : <p className="flex items-center gap-2 text-sm text-muted-foreground"><IconLock className="size-4" />Exercice clos : plus aucune écriture n&apos;est possible. Les états restent consultables.</p>}
          </CardContent>
        </Card>)}
      <ReasonDialog open={ask} onOpenChange={setAsk} optional title="Clôturer cet exercice ?" confirm="Clôturer définitivement" destructive
        description="Écritures de résultat et d'à-nouveaux générées, périodes verrouillées. Cette opération ne peut pas être annulée."
        onConfirm={async () => { await call(`/closing/${fy}/close`, "POST", undefined, "Exercice clôturé, à-nouveaux reportés"); checks.reload(); meta.reload() }} />
    </AccPage>
  )
}
