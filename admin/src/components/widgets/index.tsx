import * as React from "react"
import { cn } from "cn"

import { Card, CardAction, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { Progress } from "@/components/ui/progress"

/** Widgets réutilisables, transposés des widgets de Viho (cartes de
 *  statistiques à icône ronde, cartes de graphique, activité, progression). */

export type Tone = "primary" | "gold" | "success" | "info" | "danger" | "muted"

const TONES: Record<Tone, { soft: string; dot: string }> = {
  primary: { soft: "bg-primary/10 text-primary", dot: "bg-primary" },
  gold: { soft: "bg-chart-2/20 text-warning", dot: "bg-chart-2" },
  success: { soft: "bg-success/10 text-success", dot: "bg-success" },
  info: { soft: "bg-info/10 text-info", dot: "bg-info" },
  danger: { soft: "bg-destructive/10 text-destructive", dot: "bg-destructive" },
  muted: { soft: "bg-muted text-muted-foreground", dot: "bg-muted-foreground" },
}

type IconType = React.ComponentType<{ className?: string }>

/** Icône dans un cercle coloré. */
export function IconCircle({ icon: Icon, tone = "primary", className }: { icon: IconType; tone?: Tone; className?: string }) {
  return (
    <span className={cn("flex size-12 shrink-0 items-center justify-center rounded-full", TONES[tone].soft, className)}>
      <Icon className="size-6" />
    </span>
  )
}

/** Carte de statistique : libellé, valeur, icône ronde et variation/indication. */
export function StatWidget({
  label,
  value,
  icon,
  tone = "primary",
  hint,
  badge,
}: {
  label: string
  value: string
  icon: IconType
  tone?: Tone
  hint?: React.ReactNode
  badge?: React.ReactNode
}) {
  return (
    <Card className="@container/card gap-0 py-5">
      <CardContent className="flex items-center gap-4 px-5">
        <IconCircle icon={icon} tone={tone} className="size-11" />
        <div className="min-w-0 flex-1">
          <p className="truncate text-sm text-muted-foreground">{label}</p>
          <p className="text-xl leading-tight font-bold tabular-nums @[260px]/card:text-2xl">{value}</p>
        </div>
      </CardContent>
      {(hint || badge) && (
        <div className="mt-4 flex items-center justify-between gap-2 border-t px-5 pt-3 text-xs text-muted-foreground">
          <span className="min-w-0">{hint}</span>
          {badge}
        </div>
      )}
    </Card>
  )
}

/** Carte à en-tête (titre, sous-titre, action) pour un graphique ou une liste. */
export function ChartCard({
  title,
  description,
  action,
  children,
  className,
}: {
  title: string
  description?: string
  action?: React.ReactNode
  children: React.ReactNode
  className?: string
}) {
  return (
    <Card className={cn("@container/card", className)}>
      <CardHeader className="border-b">
        <CardTitle>{title}</CardTitle>
        {description && <CardDescription>{description}</CardDescription>}
        {action && <CardAction>{action}</CardAction>}
      </CardHeader>
      <CardContent className="px-3 sm:px-6">{children}</CardContent>
    </Card>
  )
}

export type ActivityItem = {
  key: string
  title: React.ReactNode
  meta?: React.ReactNode
  tone?: Tone
  trailing?: React.ReactNode
}

/** Liste d'activité à pastilles sur une ligne verticale (« recent activity »). */
export function ActivityList({ items }: { items: ActivityItem[] }) {
  return (
    <ul className="flex flex-col">
      {items.map((it, i) => (
        <li key={it.key} className="relative flex items-center gap-3 py-2.5">
          {i < items.length - 1 && <span className="absolute top-1/2 -bottom-1/2 left-[5px] w-px bg-border" />}
          <span className={cn("relative size-[11px] shrink-0 rounded-full ring-4 ring-card", TONES[it.tone ?? "primary"].dot)} />
          <div className="min-w-0 flex-1 text-sm">
            <div className="truncate font-medium">{it.title}</div>
            {it.meta && <div className="truncate text-xs text-muted-foreground">{it.meta}</div>}
          </div>
          {it.trailing}
        </li>
      ))}
    </ul>
  )
}

/** Ligne avec libellé, valeur et barre de progression. */
export function ProgressRow({ label, value, total, display }: { label: string; value: number; total: number; display?: string }) {
  const pct = total > 0 ? Math.round((value / total) * 100) : 0
  return (
    <div className="grid gap-1.5">
      <div className="flex items-baseline justify-between gap-2 text-sm">
        <span className="truncate font-medium">{label}</span>
        <span className="shrink-0 text-xs text-muted-foreground tabular-nums">{display ?? `${value} · ${pct} %`}</span>
      </div>
      <Progress value={pct} className="h-2" />
    </div>
  )
}
