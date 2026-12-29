"use client"

import * as React from "react"
import { toast } from "sonner"
import { IconDownload, IconMail, IconPill, IconMotorbike, IconUsers } from "@tabler/icons-react"

import { ConsoleShell } from "@/components/console-shell"
import { SimpleTable } from "@/components/simple-table"
import { SearchInput } from "@/components/service-ui"
import { StatWidget } from "@/components/widgets"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select"
import { useApi, useAuth } from "@/lib/auth"
import { when } from "@/lib/api"
import { downloadFile } from "@/lib/download"

type Row = { id: number; email: string; source: string; created_at: string | null }
type Summary = { by_source: Record<string, number>; total: number; distinct_emails: number }

const SOURCES: Record<string, string> = {
  accueil: "Sortie officielle (haut de page)",
  bandeau: "Sortie officielle (bas de page)",
  pharmacie: "Pharmacie",
  coursier: "Coursier",
}

const nf = new Intl.NumberFormat("fr-FR")

/** « Inscriptions du site » : les adresses laissées sur pokou.app (« Me
 *  prévenir de la sortie », « Inscrire ma pharmacie », « Devenir coursier »).
 *  Le serveur ne garde que l'adresse, le formulaire et la date ; aucun
 *  e-mail n'est envoyé automatiquement. */
export default function SiteInscriptionsPage() {
  const { can } = useAuth()
  const [q, setQ] = React.useState("")
  const [source, setSource] = React.useState("all")
  const [dateFrom, setDateFrom] = React.useState("")
  const [dateTo, setDateTo] = React.useState("")
  const [page, setPage] = React.useState(1)
  const [exporting, setExporting] = React.useState(false)

  const filters = new URLSearchParams()
  if (q) filters.set("q", q)
  if (source !== "all") filters.set("source", source)
  if (dateFrom) filters.set("date_from", dateFrom)
  if (dateTo) filters.set("date_to", dateTo)
  const listParams = new URLSearchParams(filters)
  listParams.set("page", String(page))
  listParams.set("size", "50")

  const summary = useApi<Summary>("/admin/site-inscriptions/summary")
  const list = useApi<{ items: Row[]; total: number }>(`/admin/site-inscriptions?${listParams}`)
  const s = summary.data

  function filter(fn: () => void) { fn(); setPage(1) }

  async function exportCsv() {
    setExporting(true)
    try {
      await downloadFile(`/admin/site-inscriptions/export.csv?${filters}`, "pokou-inscriptions-site.csv")
    } catch (e) {
      toast.error((e as Error).message)
    } finally {
      setExporting(false)
    }
  }

  const count = (key: string) => (s ? nf.format(s.by_source[key] ?? 0) : "…")

  return (
    <ConsoleShell title="Inscriptions du site" permission="users.view"
      actions={can("users.view") && <Button variant="outline" disabled={exporting} onClick={exportCsv}><IconDownload /> Exporter (CSV)</Button>}>
      {summary.error && <p className="text-sm text-destructive">{summary.error}</p>}
      <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
        <StatWidget label="Sortie officielle" icon={IconMail} tone="primary"
          value={s ? nf.format((s.by_source.accueil ?? 0) + (s.by_source.bandeau ?? 0)) : "…"}
          hint={s ? `${count("accueil")} en haut de page, ${count("bandeau")} en bas` : undefined} />
        <StatWidget label="Pharmacies" icon={IconPill} tone="success" value={count("pharmacie")} />
        <StatWidget label="Coursiers" icon={IconMotorbike} tone="gold" value={count("coursier")} />
        <StatWidget label="Adresses distinctes" icon={IconUsers} tone="info"
          value={s ? nf.format(s.distinct_emails) : "…"} hint={s ? `${nf.format(s.total)} inscriptions en tout` : undefined} />
      </div>

      <div className="flex flex-col gap-3">
        <div className="flex flex-wrap items-end gap-2">
          <div className="grid gap-1">
            <Label className="text-xs text-muted-foreground">Recherche</Label>
            <SearchInput className="w-56" placeholder="Adresse e-mail…" onSearch={(v) => filter(() => setQ(v))} />
          </div>
          <div className="grid gap-1">
            <Label className="text-xs text-muted-foreground">Formulaire</Label>
            <Select value={source} onValueChange={(v) => filter(() => setSource(v))}>
              <SelectTrigger className="w-64"><SelectValue /></SelectTrigger>
              <SelectContent>
                <SelectItem value="all">Tous les formulaires</SelectItem>
                {Object.entries(SOURCES).map(([k, v]) => <SelectItem key={k} value={k}>{v}</SelectItem>)}
              </SelectContent>
            </Select>
          </div>
          <div className="grid gap-1">
            <Label htmlFor="from" className="text-xs text-muted-foreground">Du</Label>
            <Input id="from" type="date" className="w-40" value={dateFrom} onChange={(e) => filter(() => setDateFrom(e.target.value))} />
          </div>
          <div className="grid gap-1">
            <Label htmlFor="to" className="text-xs text-muted-foreground">Au</Label>
            <Input id="to" type="date" className="w-40" value={dateTo} onChange={(e) => filter(() => setDateTo(e.target.value))} />
          </div>
        </div>
        {list.error && <p className="text-sm text-destructive">{list.error}</p>}
        <SimpleTable
          rows={list.data?.items ?? null}
          page={page} total={list.data?.total} size={50} onPage={setPage}
          searchable={false}
          empty="Aucune inscription ne correspond."
          columns={[
            { header: "Adresse e-mail", cell: (r) => <span className="font-medium">{r.email}</span> },
            { header: "Formulaire", cell: (r) => <Badge variant="outline">{SOURCES[r.source] ?? r.source}</Badge> },
            { header: "Date", cell: (r) => when(r.created_at) },
          ]}
        />
      </div>
    </ConsoleShell>
  )
}
