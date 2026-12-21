import * as React from "react"
import { cn } from "cn"
import { IconArrowUp } from "@tabler/icons-react"

import { Card, CardContent } from "@/components/ui/card"
import { Progress } from "@/components/ui/progress"

/** Widgets réutilisables, repris de ceux de Viho (Dashboard « Default » et
 *  Widgets « General ») aux couleurs de Pokou :
 *  - StatWidget      : « income-card » (pastille ronde, valeur, libellé, flèche)
 *  - SolidWidget     : « static-top-widget » (fond plein, grande icône estompée)
 *  - GreetingWidget  : « profile-greeting » (carte d'accueil à confettis)
 *  - ChartCard       : carte à en-tête « header-top » (titre + sous-titre)
 *  - ActivityList    : liste « latest-update » (pastille, titre, détail)
 *  - ProgressRow     : libellé, valeur et barre de progression fine */

export type Tone = "primary" | "gold" | "success" | "info" | "danger" | "muted"

const TONES: Record<Tone, { soft: string; text: string; dot: string; hover: string; bg: string }> = {
  primary: { soft: "bg-primary/10 text-primary", text: "text-primary", dot: "bg-primary", hover: "group-hover:bg-primary", bg: "bg-primary" },
  gold: { soft: "bg-chart-2/15 text-warning", text: "text-warning", dot: "bg-chart-2", hover: "group-hover:bg-chart-2", bg: "bg-chart-2" },
  success: { soft: "bg-success/10 text-success", text: "text-success", dot: "bg-success", hover: "group-hover:bg-success", bg: "bg-success" },
  info: { soft: "bg-info/10 text-info", text: "text-info", dot: "bg-info", hover: "group-hover:bg-info", bg: "bg-info" },
  danger: { soft: "bg-destructive/10 text-destructive", text: "text-destructive", dot: "bg-destructive", hover: "group-hover:bg-destructive", bg: "bg-destructive" },
  muted: { soft: "bg-muted text-muted-foreground", text: "text-muted-foreground", dot: "bg-muted-foreground", hover: "group-hover:bg-muted-foreground", bg: "bg-muted-foreground" },
}

type IconType = React.ComponentType<{ className?: string }>

/** Icône dans un cercle coloré (« round-box »). */
export function IconCircle({ icon: Icon, tone = "primary", className }: { icon: IconType; tone?: Tone; className?: string }) {
  return (
    <span className={cn("flex size-[55px] shrink-0 items-center justify-center rounded-full", TONES[tone].soft, className)}>
      <Icon className="size-[25px]" />
    </span>
  )
}

/** Petite flèche ronde de Viho (« toprightarrow ») suivie d'un texte. */
function ArrowLink({ tone, children }: { tone: Tone; children: React.ReactNode }) {
  return (
    <span className={cn("mx-auto flex w-fit items-center text-xs font-bold", TONES[tone].text)}>
      <span className={cn("mr-2 inline-grid size-[18px] place-items-center rounded-full", TONES[tone].soft)}>
        <IconArrowUp className="size-3 rotate-45" stroke={3} />
      </span>
      {children}
    </span>
  )
}

/** Carte de statistique « income-card » : cercle d'icône qui se remplit au
 *  survol, valeur, libellé, variation (`delta`) et indication (`hint`). */
export function StatWidget({
  label,
  value,
  icon: Icon,
  tone = "primary",
  hint,
  badge,
  delta,
}: {
  label: string
  value: string
  icon: IconType
  tone?: Tone
  hint?: React.ReactNode
  badge?: React.ReactNode
  delta?: React.ReactNode
}) {
  const t = TONES[tone]
  return (
    <Card className="group relative gap-0 overflow-hidden py-0 transition-all duration-300">
      <Icon className="pointer-events-none absolute -top-[25px] -right-[25px] size-[100px] -rotate-[135deg] text-primary opacity-[0.05]" />
      <CardContent className="relative px-[15px] py-[22px] text-center">
        <span className={cn("mx-auto mb-[25px] flex size-[55px] items-center justify-center rounded-full transition-all duration-500 group-hover:text-white", t.soft, t.hover)}>
          <Icon className="size-[25px] transition-all duration-500" />
        </span>
        <h5 className="text-[22px] leading-tight font-bold tabular-nums">{value}</h5>
        <p className="mt-1 mb-[14px] text-[12px] font-medium text-[#999]">{label}</p>
        {delta && <ArrowLink tone={tone}>{delta}</ArrowLink>}
        {badge && <div className="mt-2 flex justify-center">{badge}</div>}
        {hint && <p className="mt-2 mb-0 text-[12px] font-medium text-[#717171] first-letter:uppercase">{hint}</p>}
      </CardContent>
    </Card>
  )
}

/** Widget « static-top-widget » : fond plein, icône à gauche, valeur à droite
 *  et grande icône estompée qui s'incline au survol. */
export function SolidWidget({
  label,
  value,
  icon: Icon,
  tone = "primary",
  hint,
}: {
  label: string
  value: string
  icon: IconType
  tone?: Tone
  hint?: React.ReactNode
}) {
  return (
    <Card className="group gap-0 overflow-hidden border-0 py-0">
      <CardContent className={cn("relative flex flex-1 items-center px-5 py-6 text-white", TONES[tone].bg)}>
        <Icon className="size-[30px] shrink-0" />
        <div className="min-w-0 pl-5 lg:pl-6">
          <span className="block text-[14px] font-medium leading-tight">{label}</span>
          <h4 className="mb-0 text-[22px] leading-tight break-words font-semibold tabular-nums">{value}</h4>
          {hint && <span className="block text-[12px] font-medium leading-tight opacity-80">{hint}</span>}
        </div>
        <Icon className="pointer-events-none absolute top-[6px] -right-[14px] size-[100px] opacity-20 transition-all duration-300 group-hover:scale-110 group-hover:-rotate-[5deg]" />
      </CardContent>
    </Card>
  )
}

const CONFETTI = [7, 14, 21, 28, 35, 42, 49, 56, 63, 70, 77, 84, 91]

/** Carte d'accueil « profile-greeting » : fond dégradé terre cuite, confettis
 *  qui montent, titre clair, texte, bouton clair. */
export function GreetingWidget({
  title,
  text,
  action,
}: {
  title: React.ReactNode
  text?: React.ReactNode
  action?: React.ReactNode
}) {
  return (
    <Card className="profile-greeting relative gap-0 overflow-hidden border-0 py-0 text-center">
      <div className="confetti" aria-hidden="true">
        {CONFETTI.map((left, i) => (
          <span key={left} className="confetti-piece" style={{ left: `${left}%`, animationDuration: `${4 + (i % 4)}s`, animationDelay: `${(i % 5) * 0.4}s`, rotate: `${((i * 47) % 120) - 60}deg` }} />
        ))}
      </div>
      <CardContent className="relative z-[2] px-[30px] pt-[40px] pb-[34px]">
        <h3 className="mb-[10px] text-[24px] leading-snug font-bold text-white">{title}</h3>
        {text && <p className="mx-auto mb-[15px] max-w-md px-[15px] text-[14px] leading-[25px] text-white/70">{text}</p>}
        {action}
      </CardContent>
    </Card>
  )
}

/** Carte à en-tête (titre 18 px gras, sous-titre 12 px, action) pour un
 *  graphique ou une liste. `flush` retire le remplissage du corps (graphique
 *  pleine largeur, comme `p-0` chez Viho). */
export function ChartCard({
  title,
  description,
  action,
  children,
  className,
  flush,
}: {
  title: string
  description?: string
  action?: React.ReactNode
  children: React.ReactNode
  className?: string
  flush?: boolean
}) {
  return (
    <Card className={cn("@container/card gap-0 py-0", className)}>
      <div className="flex flex-wrap items-center justify-between gap-x-6 gap-y-3 px-[30px] pt-[30px] pb-[20px] @max-md/card:px-5 @max-md/card:pt-5">
        <div className="min-w-0">
          <h5 className="text-[18px] leading-tight font-bold">{title}</h5>
          {description && <p className="mt-1 mb-0 text-[12px] font-medium text-[#999]">{description}</p>}
        </div>
        {action}
      </div>
      <CardContent className={cn(flush ? "p-0" : "px-[30px] pb-[30px] @max-md/card:px-5 @max-md/card:pb-5")}>{children}</CardContent>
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

/** Liste « latest-update » : pastille ronde teintée, titre, détail, et à
 *  droite une action ; la ligne se teinte d'or au survol. */
export function ActivityList({ items }: { items: ActivityItem[] }) {
  return (
    <ul className="flex flex-col">
      {items.map((it) => (
        <li key={it.key} className="flex items-center gap-5 px-2 py-[11px] transition-colors duration-500 hover:bg-chart-2/10">
          <span className={cn("flex size-[34px] shrink-0 items-center justify-center rounded-full", TONES[it.tone ?? "primary"].soft)}>
            <span className={cn("size-2.5 rounded-full", TONES[it.tone ?? "primary"].dot)} />
          </span>
          <div className="min-w-0 flex-1">
            <div className="truncate text-[14px] font-semibold">{it.title}</div>
            {it.meta && <p className="mb-0 truncate text-[12px] font-medium text-[#717171]">{it.meta}</p>}
          </div>
          {it.trailing}
        </li>
      ))}
    </ul>
  )
}

/** Ligne avec libellé, valeur et barre de progression fine. */
export function ProgressRow({ label, value, total, display }: { label: string; value: number; total: number; display?: string }) {
  const pct = total > 0 ? Math.round((value / total) * 100) : 0
  return (
    <div className="grid gap-1.5">
      <div className="flex items-baseline justify-between gap-2 text-sm">
        <span className="truncate font-semibold">{label}</span>
        <span className="shrink-0 text-xs font-medium text-[#717171] tabular-nums">{display ?? `${value} · ${pct} %`}</span>
      </div>
      <Progress value={pct} className="h-[6px]" />
    </div>
  )
}
