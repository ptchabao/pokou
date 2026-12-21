"use client"

import * as React from "react"
import Link from "next/link"
import { cn } from "cn"
import {
  IconBuildingStore,
  IconCertificate,
  IconFirstAidKit,
  IconFlag,
  IconMessages,
  IconPigMoney,
  IconUsers,
  IconUsersGroup,
} from "@tabler/icons-react"
import { Area, AreaChart, Bar, BarChart, CartesianGrid, PolarAngleAxis, RadialBar, RadialBarChart, XAxis } from "recharts"

import { ConsoleShell } from "@/components/console-shell"
import { Card } from "@/components/ui/card"
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table"
import { Badge } from "@/components/ui/badge"
import { ChartConfig, ChartContainer, ChartLegend, ChartLegendContent, ChartTooltip, ChartTooltipContent } from "@/components/ui/chart"
import { ToggleGroup, ToggleGroupItem } from "@/components/ui/toggle-group"
import { ActivityList, ChartCard, GreetingWidget, StatWidget } from "@/components/widgets"
import { useApi, useAuth } from "@/lib/auth"
import { fcfa } from "@/lib/api"
import { STATUS_LABELS } from "@/lib/labels"

/** Chaque section n'est présente que si le serveur l'a jugée permise au rôle :
 *  une section interdite est absente, jamais à zéro. */
type Overview = {
  users?: { total: number; new_7d: number; active_7d: number }
  messages?: { direct: number; group: number; days: number }
  groups?: number
  kory?: { open_pots: number; confirmed_amount: number }
  honam?: { orders_by_status: Record<string, number>; pharmacies: number }
  assime?: { live_products: number }
  certified?: { active: number }
  reports?: { open: number }
  activity?: { date: string; signups: number; direct: number; group: number }[]
}

type Queue = { key: string; label: string; count: number; urgent: number; href: string }

const nf = new Intl.NumberFormat("fr-FR")

function greeting() {
  const h = new Date().getHours()
  return h < 12 ? "Bonjour" : h < 18 ? "Bon après-midi" : "Bonsoir"
}

const chartConfig = {
  direct: { label: "Messages directs", color: "var(--chart-1)" },
  group: { label: "Messages de groupe", color: "var(--chart-2)" },
  signups: { label: "Inscriptions", color: "var(--chart-3)" },
} satisfies ChartConfig

const radialConfig = { value: { label: "Utilisateurs actifs", color: "var(--chart-1)" } } satisfies ChartConfig

const dayLabel = (v: string) => new Date(v).toLocaleDateString("fr-FR", { day: "numeric", month: "short" })
const longDay = (v: unknown) => new Date(String(v)).toLocaleDateString("fr-FR", { day: "numeric", month: "long" })

export default function DashboardPage() {
  const { me, can } = useAuth()
  const [days, setDays] = React.useState("30")
  const { data, error } = useApi<Overview>(`/admin/overview?days=${days}`)
  const queues = useApi<{ items: Queue[] }>("/admin/queues")

  // La permission du domaine décide de chaque widget (comme la barre latérale) ;
  // le serveur, lui, n'envoie de toute façon que les sections permises.
  const users = can("users.view") ? data?.users : undefined
  const messages = can("users.view") ? data?.messages : undefined
  const groups = can("users.view") ? data?.groups : undefined
  const activity = can("users.view") ? data?.activity : undefined
  const kory = can("kory.view") ? data?.kory : undefined
  const honam = can("honam.view") ? data?.honam : undefined
  const assime = can("assime.view") ? data?.assime : undefined
  const certified = can("certified.view") ? data?.certified : undefined
  const reports = can("reports.view") ? data?.reports : undefined
  const honamTotal = honam ? Object.values(honam.orders_by_status).reduce((a, b) => a + b, 0) : 0
  const queueItems = queues.data?.items ?? []

  const anyDomain = ["users.view", "kory.view", "honam.view", "assime.view", "certified.view", "reports.view"].some(can)
  const loaded = !!data || !!error
  const headline =
    reports && reports.open > 0
      ? `${reports.open} signalement${reports.open > 1 ? "s" : ""} attend${reports.open > 1 ? "ent" : ""} une décision`
      : anyDomain
        ? "Tout est calme dans la communauté"
        : "Bienvenue dans la console"
  const hasStats = !!(users || messages || groups || kory || honam || assime || certified || reports)

  const sum = (k: "signups" | "direct" | "group") => (activity ?? []).reduce((a, r) => a + r[k], 0)
  const activePct = users && users.total > 0 ? Math.round((users.active_7d / users.total) * 100) : 0

  // Les cartes de statistiques, dans l'ordre ; seules celles permises existent.
  const stats: React.ReactNode[] = []
  if (users) stats.push(
    <StatWidget key="users" label="Utilisateurs" icon={IconUsers} tone="primary" value={nf.format(users.total)}
      delta={`+${nf.format(users.new_7d)} en 7 j`} hint={`${nf.format(users.active_7d)} actifs ces 7 derniers jours`} />)
  if (messages) stats.push(
    <StatWidget key="messages" label={`Messages (${days} j)`} icon={IconMessages} tone="gold" value={nf.format(messages.direct + messages.group)}
      hint={`${nf.format(messages.direct)} directs · ${nf.format(messages.group)} en groupe`} />)
  if (kory) stats.push(
    <StatWidget key="kory" label="Kory" icon={IconPigMoney} tone="gold" value={fcfa(kory.confirmed_amount)}
      hint={`${nf.format(kory.open_pots)} cagnottes ouvertes`} />)
  if (reports) stats.push(
    <StatWidget key="reports" label="Signalements ouverts" icon={IconFlag} tone="danger" value={nf.format(reports.open)}
      badge={reports.open > 0 && <Badge variant="destructive">À traiter</Badge>}
      hint="File de modération" />)
  if (honam) stats.push(
    <StatWidget key="honam" label="Honam" icon={IconFirstAidKit} tone="success" value={nf.format(honamTotal)}
      hint={`commandes · ${nf.format(honam.pharmacies)} pharmacies`} />)
  if (assime) stats.push(<StatWidget key="assime" label="Assimé" icon={IconBuildingStore} tone="primary" value={nf.format(assime.live_products)} hint="annonces en ligne" />)
  if (certified) stats.push(<StatWidget key="certified" label="Pokou certifié" icon={IconCertificate} tone="gold" value={nf.format(certified.active)} hint="abonnements actifs" />)
  if (groups !== undefined) stats.push(<StatWidget key="groups" label="Groupes" icon={IconUsersGroup} tone="info" value={nf.format(groups)} hint="groupes et communautés" />)
  const besideGreeting = activity ? stats.slice(0, 2) : []
  const otherStats = activity ? stats.slice(2) : stats

  const showQueues = queueItems.length > 0 || !!queues.error
  const hasLeft = !!(users || showQueues || honam)

  return (
    <ConsoleShell title="Tableau de bord" permission="dashboard.view">
      {error && <p className="text-sm text-destructive">{error}</p>}

      <div className="grid grid-cols-1 gap-[30px] @5xl/main:grid-cols-12">
        <div className={cn("grid content-start gap-[30px]", activity ? "@5xl/main:col-span-5" : "@5xl/main:col-span-12")}>
          <GreetingWidget
            title={`${greeting()}${me?.full_name ? `, ${me.full_name.split(" ")[0]}` : ""} !`}
            text={`${headline}.${users ? ` ${nf.format(users.new_7d)} nouvelle${users.new_7d > 1 ? "s" : ""} personne${users.new_7d > 1 ? "s" : ""} cette semaine.` : ""}`}
            action={<Link href="/account/" className="inline-block rounded-[4px] bg-white px-4 py-[7px] text-[13px] font-bold text-primary transition-colors hover:bg-white/90">Mon profil</Link>}
          />
          {besideGreeting.length > 0 && <div className="grid grid-cols-2 gap-[30px] @max-xl/main:gap-4">{besideGreeting}</div>}
        </div>

        {activity && (
          <div className="@5xl/main:col-span-7">
            <ChartCard className="h-full" title="Activité" description="Messages envoyés et inscriptions, par jour" flush
              action={
                <ToggleGroup type="single" value={days} onValueChange={(v) => v && setDays(v)} variant="outline" size="sm">
                  <ToggleGroupItem value="90">3 mois</ToggleGroupItem>
                  <ToggleGroupItem value="30">30 jours</ToggleGroupItem>
                  <ToggleGroupItem value="7">7 jours</ToggleGroupItem>
                </ToggleGroup>
              }>
              <ChartContainer config={chartConfig} className="aspect-auto h-[400px] w-full pr-3 pb-3 pl-1">
                <AreaChart data={activity}>
                  <defs>
                    {(["direct", "group", "signups"] as const).map((k) => (
                      <linearGradient key={k} id={`fill-${k}`} x1="0" y1="0" x2="0" y2="1">
                        <stop offset="5%" stopColor={`var(--color-${k})`} stopOpacity={0.6} />
                        <stop offset="95%" stopColor={`var(--color-${k})`} stopOpacity={0.05} />
                      </linearGradient>
                    ))}
                  </defs>
                  <CartesianGrid vertical={false} strokeDasharray="4 4" />
                  <XAxis dataKey="date" tickLine={false} axisLine={false} tickMargin={8} minTickGap={32} tickFormatter={dayLabel} />
                  <ChartTooltip cursor={false} content={<ChartTooltipContent indicator="dot" labelFormatter={longDay} />} />
                  <Area dataKey="group" type="monotone" fill="url(#fill-group)" stroke="var(--color-group)" stackId="m" />
                  <Area dataKey="direct" type="monotone" fill="url(#fill-direct)" stroke="var(--color-direct)" stackId="m" />
                  <Area dataKey="signups" type="monotone" fill="url(#fill-signups)" stroke="var(--color-signups)" />
                  <ChartLegend content={<ChartLegendContent />} />
                </AreaChart>
              </ChartContainer>
            </ChartCard>
          </div>
        )}
      </div>

      {loaded && !hasStats && !activity && queues.data && queueItems.length === 0 && (
        <p className="text-sm text-muted-foreground">
          Aucune statistique n&apos;est associée à ton rôle. Utilise le menu pour accéder aux pages que ton rôle permet.
        </p>
      )}

      {otherStats.length > 0 && (
        <div className="grid grid-cols-1 gap-[30px] @lg/main:grid-cols-2 @5xl/main:grid-cols-4 @max-xl/main:gap-4">{otherStats}</div>
      )}

      {(hasLeft || activity) && (
        <div className="grid grid-cols-1 gap-[30px] @5xl/main:grid-cols-12">
          {hasLeft && (
            <div className={cn("grid content-start gap-[30px]", activity ? "@5xl/main:col-span-8" : "@5xl/main:col-span-12")}>
              {(users || showQueues) && (
                <div className={cn("grid grid-cols-1 gap-[30px]", users && showQueues && "@3xl/main:grid-cols-2")}>
                  {users && (
                    <ChartCard title="Utilisateurs actifs" description={`${activePct} % de la communauté, sur 7 jours`} flush>
                      <ChartContainer config={radialConfig} className="mx-auto aspect-square h-[300px]">
                        <RadialBarChart data={[{ name: "actifs", value: activePct, fill: "var(--color-value)" }]} startAngle={90} endAngle={-270} innerRadius="68%" outerRadius="92%">
                          <PolarAngleAxis type="number" domain={[0, 100]} tick={false} />
                          <RadialBar dataKey="value" background cornerRadius={20} />
                          <text x="50%" y="48%" textAnchor="middle" dominantBaseline="middle" className="fill-foreground text-[34px] font-bold">{activePct} %</text>
                          <text x="50%" y="60%" textAnchor="middle" className="fill-muted-foreground text-[12px]">{`${nf.format(users.active_7d)} sur ${nf.format(users.total)}`}</text>
                        </RadialBarChart>
                      </ChartContainer>
                    </ChartCard>
                  )}
                  {showQueues && (
                    <ChartCard title="À traiter" description="Les files qui demandent une décision de l'équipe">
                      {queues.error && <p className="text-sm text-destructive">{queues.error}</p>}
                      <ActivityList items={queueItems.map((q) => ({
                        key: q.key,
                        tone: q.urgent > 0 ? "danger" : q.count ? "primary" : "muted",
                        title: <Link href={q.href} className="hover:text-primary">{q.label}</Link>,
                        meta: q.urgent > 0 ? `${nf.format(q.urgent)} en retard` : undefined,
                        trailing: <Badge variant={q.count ? "default" : "outline"} className="tabular-nums">{nf.format(q.count)}</Badge>,
                      }))} />
                    </ChartCard>
                  )}
                </div>
              )}
              {honam && (
                <ChartCard title="Commandes Honam" description="Répartition par statut" flush>
                  <Table className="table-bordernone">
                    <TableHeader className="bg-transparent">
                      <TableRow>
                        <TableHead className="pl-[30px]">Statut</TableHead>
                        <TableHead className="text-right">Commandes</TableHead>
                        <TableHead className="pr-[30px] text-right">Part</TableHead>
                      </TableRow>
                    </TableHeader>
                    <TableBody>
                      {Object.entries(honam.orders_by_status).map(([status, n]) => (
                        <TableRow key={status}>
                          <TableCell className="pl-[30px] font-semibold">{STATUS_LABELS[status] ?? status}</TableCell>
                          <TableCell className="text-right tabular-nums">{nf.format(n)}</TableCell>
                          <TableCell className="pr-[30px] text-right tabular-nums">{honamTotal > 0 ? Math.round((n / honamTotal) * 100) : 0} %</TableCell>
                        </TableRow>
                      ))}
                      {honamTotal === 0 && (
                        <TableRow><TableCell colSpan={3} className="pl-[30px]">Aucune commande.</TableCell></TableRow>
                      )}
                    </TableBody>
                  </Table>
                </ChartCard>
              )}
            </div>
          )}
          {activity && (
            <div className={cn("grid content-start gap-[30px]", hasLeft ? "@5xl/main:col-span-4" : "@5xl/main:col-span-12")}>
              <ChartCard title="Inscriptions" description={`${nf.format(sum("signups"))} sur ${days} jours`} flush>
                <ChartContainer config={chartConfig} className="aspect-auto h-[240px] w-full px-3 pb-3">
                  <BarChart data={activity}>
                    <CartesianGrid vertical={false} strokeDasharray="4 4" />
                    <XAxis dataKey="date" tickLine={false} axisLine={false} tickMargin={8} minTickGap={32} tickFormatter={dayLabel} />
                    <ChartTooltip cursor={false} content={<ChartTooltipContent hideLabel />} />
                    <Bar dataKey="signups" fill="var(--color-signups)" radius={[4, 4, 0, 0]} />
                  </BarChart>
                </ChartContainer>
              </ChartCard>
              <Card className="gap-0 py-0">
                <div className="px-[30px] pt-[30px] pb-3">
                  <h5 className="text-[18px] leading-tight font-bold">Messages</h5>
                  <p className="mt-1 mb-0 text-[12px] font-medium text-[#999]">{days} derniers jours</p>
                  <h2 className="mt-4 mb-0 text-[22px] font-bold tabular-nums">{nf.format(sum("direct") + sum("group"))}</h2>
                  <p className="mb-0 text-[12px] font-medium text-[#999]">{`${nf.format(sum("direct"))} directs · ${nf.format(sum("group"))} en groupe`}</p>
                </div>
                <ChartContainer config={chartConfig} className="aspect-auto h-[220px] w-full">
                  <AreaChart data={activity} margin={{ left: 0, right: 0, bottom: 0 }}>
                    <defs>
                      <linearGradient id="fill-msg" x1="0" y1="0" x2="0" y2="1">
                        <stop offset="5%" stopColor="var(--color-direct)" stopOpacity={0.5} />
                        <stop offset="95%" stopColor="var(--color-direct)" stopOpacity={0.03} />
                      </linearGradient>
                    </defs>
                    <ChartTooltip cursor={false} content={<ChartTooltipContent indicator="dot" labelFormatter={longDay} />} />
                    <Area dataKey="group" type="monotone" fill="url(#fill-msg)" stroke="var(--color-group)" stackId="m" />
                    <Area dataKey="direct" type="monotone" fill="url(#fill-msg)" stroke="var(--color-direct)" stackId="m" />
                  </AreaChart>
                </ChartContainer>
              </Card>
            </div>
          )}
        </div>
      )}
    </ConsoleShell>
  )
}
