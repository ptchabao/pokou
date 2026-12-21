"use client"

import * as React from "react"
import { IconCircleCheck, IconAlertTriangle } from "@tabler/icons-react"

import { AccPage, ErrorNote, P } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card"
import { when } from "@/lib/api"
import { AUDIT_ACTIONS } from "@/lib/audit-labels"
import { useApi } from "@/lib/auth"

type Log = { id: number; action: string; entity_type: string; entity_id: number | null; changes: Record<string, unknown> | null; actor: string | null; at: string; ip: string | null }
type Control = { key: string; label: string; count: number; ok: boolean; help: string }

export default function AuditPage() {
  const [page, setPage] = React.useState(1)
  const logs = useApi<{ items: Log[]; total: number }>(`${P}/audit?page=${page}&size=30`)
  const ctl = useApi<{ items: Control[] }>(`${P}/controls`)
  return (
    <AccPage title="Audit et contrôle interne">
      <Card><CardHeader><CardTitle>Contrôles automatiques</CardTitle></CardHeader><CardContent className="grid gap-2">
        <ErrorNote error={ctl.error} />
        {ctl.data?.items.map((c) => (
          <div key={c.key} className="flex items-start gap-3 rounded-md border p-3 text-sm">
            {c.ok ? <IconCircleCheck className="mt-0.5 size-4 text-success" /> : <IconAlertTriangle className="mt-0.5 size-4 text-destructive" />}
            <div className="flex-1"><div className="font-medium">{c.label}</div><div className="text-xs text-muted-foreground">{c.help}</div></div>
            <Badge variant={c.ok ? "secondary" : "destructive"}>{c.count}</Badge>
          </div>))}
        <p className="text-xs text-muted-foreground">Séparation des responsabilités : celui qui saisit une écriture, une facture ou un règlement ne peut pas la valider. Seul le super-administrateur est exempté (aucun rôle ne lui est supérieur) ; son geste est alors marqué dans le journal ci-dessous et signalé par le contrôle « validées par leur auteur ».</p>
      </CardContent></Card>
      <h2 className="text-lg font-semibold">Journal des actions comptables</h2>
      <ErrorNote error={logs.error} />
      <SimpleTable<Log> rows={logs.data?.items ?? null} page={page} total={logs.data?.total} size={30} onPage={setPage} empty="Aucune action enregistrée." columns={[
        { header: "Quand", cell: (l) => when(l.at) }, { header: "Qui", cell: (l) => l.actor ?? "—" },
        { header: "Action", cell: (l) => AUDIT_ACTIONS[l.action] ?? l.action },
        { header: "Objet", cell: (l) => `${l.entity_type.replace("acc_", "")} ${l.entity_id ?? ""}` },
        { header: "Détail", cell: (l) => <span className="font-mono text-xs text-muted-foreground">{l.changes ? JSON.stringify(l.changes).slice(0, 90) : ""}</span> }]} />
    </AccPage>
  )
}
