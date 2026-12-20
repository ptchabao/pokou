"use client"

import * as React from "react"

import { ToggleGroup, ToggleGroupItem } from "@/components/ui/toggle-group"

export type GanttItem = {
  id: number; parent_id: number | null; code: string | null; name: string; kind: string
  start_date: string | null; end_date: string | null; progress: number; status: string
  assignee_id_name?: string
  schedule: { es: string; ef: string; slack: number; critical: boolean; conflict: boolean } | null
}
export type GanttData = {
  items: GanttItem[]
  dependencies: { id: number; predecessor_id: number; successor_id: number; lag_days: number }[]
  milestones: { id: number; name: string; due_date: string; status: string }[]
  critical_path: number[]
  finish: string | null
}

const ROW = 32
const HEAD = 44
const LEFT = 260
const DAY = 86_400_000
const t = (iso: string) => new Date(iso.slice(0, 10) + "T00:00:00Z").getTime()
const MONTHS = ["janv.", "févr.", "mars", "avr.", "mai", "juin", "juil.", "août", "sept.", "oct.", "nov.", "déc."]

type Row = { it: GanttItem; depth: number; start: number | null; end: number | null; summary: boolean }

/** Diagramme de Gantt maison (HTML + SVG) : barres d'avancement, jalons,
 *  flèches de dépendance fin → début, chemin critique en rouge. */
export function Gantt({ data }: { data: GanttData }) {
  const [chosen, setZoom] = React.useState<string | null>(null)
  const dw0 = (z: string) => (z === "day" ? 26 : z === "week" ? 10 : 3.5)

  const rows = React.useMemo<Row[]>(() => {
    const kids = new Map<number | null, GanttItem[]>()
    const ids = new Set(data.items.map((i) => i.id))
    for (const i of data.items) {
      const key = i.parent_id != null && ids.has(i.parent_id) ? i.parent_id : null
      kids.set(key, [...(kids.get(key) ?? []), i])
    }
    const out: Row[] = []
    const span = (i: GanttItem): [number | null, number | null] => {
      const c = kids.get(i.id)
      let s = i.start_date ? t(i.start_date) : null
      let e = i.end_date ? t(i.end_date) : null
      for (const k of c ?? []) {
        const [ks, ke] = span(k)
        if (ks != null && (s == null || (!i.start_date && ks < s))) s = ks
        if (ke != null && (e == null || (!i.end_date && ke > e))) e = ke
      }
      return [s, e]
    }
    const walk = (parent: number | null, depth: number) => {
      for (const i of kids.get(parent) ?? []) {
        const [s, e] = span(i)
        out.push({ it: i, depth, start: s, end: e, summary: (kids.get(i.id)?.length ?? 0) > 0 })
        walk(i.id, depth + 1)
      }
    }
    walk(null, 0)
    return out
  }, [data.items])

  const dates = [
    ...rows.flatMap((r) => [r.start, r.end]).filter((x): x is number => x != null),
    ...data.milestones.map((m) => t(m.due_date)),
  ]
  if (dates.length === 0) {
    return <p className="rounded-lg border border-dashed p-8 text-center text-sm text-muted-foreground">
      Aucun élément daté : renseigne les dates de début et de fin dans la structure (WBS) pour voir le diagramme.
    </p>
  }
  const min = Math.min(...dates) - 3 * DAY
  const max = Math.max(...dates) + 6 * DAY
  // Par défaut, le zoom qui fait tenir le projet à peu près dans la largeur.
  const spanDays = (max - min) / DAY
  const zoom = chosen ?? (spanDays <= 70 ? "day" : spanDays <= 130 ? "week" : "month")
  const dw = dw0(zoom)
  const x = (ms: number) => ((ms - min) / DAY) * dw
  const width = Math.ceil(x(max)) + 20
  const today = Date.now() - (Date.now() % DAY)
  const height = HEAD + ROW * (rows.length + 1)
  const yOf = new Map(rows.map((r, i) => [r.it.id, HEAD + ROW * (i + 1)]))
  const byId = new Map(rows.map((r) => [r.it.id, r]))
  const critical = new Set(data.critical_path)

  // En-tête : mois, puis jours (ou semaines).
  const ticks: { x: number; label: string; major: boolean }[] = []
  for (let d = min - (min % DAY); d <= max; d += DAY) {
    const dt = new Date(d)
    if (dt.getUTCDate() === 1) ticks.push({ x: x(d), label: `${MONTHS[dt.getUTCMonth()]} ${dt.getUTCFullYear()}`, major: true })
    else if (zoom === "day") ticks.push({ x: x(d), label: String(dt.getUTCDate()), major: false })
    else if (zoom === "week" && dt.getUTCDay() === 1) ticks.push({ x: x(d), label: String(dt.getUTCDate()), major: false })
  }

  return (
    <div className="flex flex-col gap-3">
      <div className="flex flex-wrap items-center gap-4 text-xs text-muted-foreground">
        <ToggleGroup type="single" variant="outline" size="sm" value={zoom} onValueChange={(v) => v && setZoom(v)}>
          <ToggleGroupItem value="day">Jours</ToggleGroupItem>
          <ToggleGroupItem value="week">Semaines</ToggleGroupItem>
          <ToggleGroupItem value="month">Mois</ToggleGroupItem>
        </ToggleGroup>
        <Legend color="bg-primary" text="Planifié (avancement en plus foncé)" />
        <Legend color="bg-destructive" text="Chemin critique" />
        <Legend color="bg-foreground/70" text="Regroupement" />
        <span className="flex items-center gap-1.5"><span className="inline-block size-2.5 rotate-45 bg-chart-2" />Jalon</span>
        {data.finish && <span>Fin au plus tôt : <b className="text-foreground">{new Intl.DateTimeFormat("fr-FR", { dateStyle: "medium" }).format(new Date(data.finish + "T00:00:00"))}</b></span>}
      </div>
      <div className="flex overflow-hidden rounded-lg border bg-card">
        <div className="shrink-0 border-r" style={{ width: LEFT }}>
          <div className="border-b bg-muted px-3 text-xs font-semibold leading-[44px]" style={{ height: HEAD }}>Élément</div>
          <div className="truncate border-b px-3 text-xs text-muted-foreground leading-8" style={{ height: ROW }}>Jalons</div>
          {rows.map((r) => (
            <div key={r.it.id} className="flex items-center gap-1 truncate border-b px-3 text-[13px]" style={{ height: ROW, paddingLeft: 12 + r.depth * 14 }}
              title={r.it.name}>
              <span className={`truncate ${r.summary ? "font-semibold" : ""} ${critical.has(r.it.id) ? "text-destructive" : ""}`}>
                {r.it.code ? `${r.it.code} ` : ""}{r.it.name}
              </span>
            </div>
          ))}
        </div>
        <div className="min-w-0 flex-1 overflow-x-auto">
          <svg width={width} height={height} role="img" aria-label="Diagramme de Gantt">
            <defs>
              <marker id="arrow" viewBox="0 0 8 8" refX="7" refY="4" markerWidth="6" markerHeight="6" orient="auto">
                <path d="M0 0 L8 4 L0 8 z" className="fill-muted-foreground" />
              </marker>
            </defs>
            <rect x={0} y={0} width={width} height={HEAD} className="fill-muted" />
            {ticks.map((k, i) => (
              <g key={i}>
                <line x1={k.x} x2={k.x} y1={k.major ? 0 : HEAD / 2} y2={height} className={k.major ? "stroke-border" : "stroke-border/40"} />
                <text x={k.x + 4} y={k.major ? 16 : 36} className="fill-muted-foreground" fontSize={11}>{k.label}</text>
              </g>
            ))}
            {Array.from({ length: rows.length + 1 }).map((_, i) => (
              <line key={i} x1={0} x2={width} y1={HEAD + ROW * (i + 1)} y2={HEAD + ROW * (i + 1)} className="stroke-border/60" />
            ))}
            {today >= min && today <= max && (
              <g>
                <line x1={x(today)} x2={x(today)} y1={HEAD} y2={height} className="stroke-info" strokeDasharray="4 3" />
                <text x={x(today) + 3} y={HEAD - 4} fontSize={10} className="fill-info">Aujourd&apos;hui</text>
              </g>
            )}
            {data.milestones.map((m) => {
              const cx = x(t(m.due_date)) + dw / 2
              const cy = HEAD + ROW / 2
              return (
                <g key={m.id}>
                  <title>{`${m.name} · ${m.due_date}`}</title>
                  <rect x={cx - 6} y={cy - 6} width={12} height={12} transform={`rotate(45 ${cx} ${cy})`}
                    className={m.status === "reached" ? "fill-success" : m.status === "missed" ? "fill-destructive" : "fill-chart-2"} />
                  <text x={cx + 11} y={cy + 4} fontSize={11} className="fill-foreground">{m.name}</text>
                </g>
              )
            })}
            {data.dependencies.map((d) => {
              const a = byId.get(d.predecessor_id), b = byId.get(d.successor_id)
              if (!a || !b || a.end == null || b.start == null) return null
              const x1 = x(a.end) + dw, y1 = yOf.get(a.it.id)! + ROW / 2
              const x2 = x(b.start), y2 = yOf.get(b.it.id)! + ROW / 2
              const mid = Math.max(x1 + 6, x2 - 6)
              const hot = critical.has(a.it.id) && critical.has(b.it.id)
              return (
                <path key={d.id} d={`M${x1} ${y1} H${mid > x2 - 2 ? x1 + 6 : mid} V${y2} H${x2 - 1}`} fill="none" markerEnd="url(#arrow)"
                  className={hot ? "stroke-destructive" : "stroke-muted-foreground"} strokeWidth={1.2} />
              )
            })}
            {rows.map((r) => {
              if (r.start == null || r.end == null) return null
              const y = yOf.get(r.it.id)!
              const x1 = x(r.start), w = Math.max(dw, x(r.end) - x1 + dw)
              const crit = critical.has(r.it.id)
              const done = Math.min(100, Math.max(0, r.it.progress)) / 100
              const info = `${r.it.name} · ${r.it.start_date ?? ""} → ${r.it.end_date ?? ""} · ${r.it.progress} %${r.it.schedule ? ` · marge ${r.it.schedule.slack} j` : ""}`
              if (r.summary) {
                return (
                  <g key={r.it.id}><title>{info}</title>
                    <path d={`M${x1} ${y + 9} h${w} v10 l-4 -4 h-${Math.max(0, w - 8)} l-4 4 z`} className="fill-foreground/70" />
                  </g>
                )
              }
              return (
                <g key={r.it.id}>
                  <title>{info}</title>
                  <rect x={x1} y={y + 7} width={w} height={18} rx={4}
                    className={`${crit ? "fill-destructive/35" : "fill-primary/35"} ${r.it.schedule?.conflict ? "stroke-warning" : ""}`}
                    strokeWidth={r.it.schedule?.conflict ? 2 : 0} />
                  <rect x={x1} y={y + 7} width={w * done} height={18} rx={4} className={crit ? "fill-destructive" : "fill-primary"} />
                  {w > 44 && <text x={x1 + 6} y={y + 20} fontSize={11} className="fill-white">{r.it.progress} %</text>}
                </g>
              )
            })}
          </svg>
        </div>
      </div>
    </div>
  )
}

function Legend({ color, text }: { color: string; text: string }) {
  return <span className="flex items-center gap-1.5"><span className={`inline-block h-2.5 w-5 rounded-sm ${color}`} />{text}</span>
}
