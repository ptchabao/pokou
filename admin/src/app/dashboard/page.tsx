"use client"

import * as React from "react"
import Link from "next/link"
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
import { Area, AreaChart, CartesianGrid, XAxis } from "recharts"

import { ConsoleShell } from "@/components/console-shell"
import { Card } from "@/components/ui/card"
import { Badge } from "@/components/ui/badge"
import { ChartConfig, ChartContainer, ChartLegend, ChartLegendContent, ChartTooltip, ChartTooltipContent } from "@/components/ui/chart"
import { ToggleGroup, ToggleGroupItem } from "@/components/ui/toggle-group"
import { ActivityList, ChartCard, ProgressRow, StatWidget } from "@/components/widgets"
import { useApi, useAuth } from "@/lib/auth"
import { Illustration } from "@/components/illustration"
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

  return (
    <ConsoleShell title="Tableau de bord" permission="dashboard.view">
      {error && <p className="text-sm text-destructive">{error}</p>}
      <Card className="flex-row items-center justify-between gap-6 overflow-hidden border-0 bg-primary py-0 text-primary-foreground">
        <div className="flex flex-col gap-1 py-6 pl-6">
          <p className="text-sm opacity-80">{greeting()}{me?.full_name ? `, ${me.full_name.split(" ")[0]}` : ""}</p>
          <h2 className="text-xl font-semibold">{headline}</h2>
          {users && <p className="text-sm opacity-80">{`${nf.format(users.new_7d)} nouvelles personnes cette semaine.`}</p>}
        </div>
        <Illustration name={reports && reports.open > 0 ? "team_work" : "all_clear"} className="hidden h-36 shrink-0 pr-6 sm:block" />
      </Card>

      {loaded && !hasStats && !activity && queues.data && queueItems.length === 0 && (
        <p className="text-sm text-muted-foreground">
          Aucune statistique n&apos;est associée à ton rôle. Utilise le menu pour accéder aux pages que ton rôle permet.
        </p>
      )}

      {hasStats && (
        <div className="grid grid-cols-1 gap-4 @xl/main:grid-cols-2 @5xl/main:grid-cols-4">
          {users && (
            <StatWidget label="Utilisateurs" icon={IconUsers} tone="primary" value={nf.format(users.total)}
              badge={<Badge variant="outline" className="text-success">+{nf.format(users.new_7d)} en 7 j</Badge>}
              hint={`${nf.format(users.active_7d)} actifs ces 7 derniers jours`} />
          )}
          {messages && (
            <StatWidget label={`Messages (${days} j)`} icon={IconMessages} tone="info" value={nf.format(messages.direct + messages.group)}
              hint={`${nf.format(messages.direct)} directs · ${nf.format(messages.group)} en groupe`} />
          )}
          {kory && (
            <StatWidget label="Kory" icon={IconPigMoney} tone="gold" value={fcfa(kory.confirmed_amount)}
              hint={`${nf.format(kory.open_pots)} cagnottes ouvertes`} />
          )}
          {reports && (
            <StatWidget label="Signalements ouverts" icon={IconFlag} tone="danger" value={nf.format(reports.open)}
              badge={reports.open > 0 && <Badge variant="destructive">À traiter</Badge>}
              hint="File de modération" />
          )}
          {honam && (
            <StatWidget label="Honam" icon={IconFirstAidKit} tone="success" value={nf.format(honamTotal)}
              hint={`commandes · ${nf.format(honam.pharmacies)} pharmacies`} />
          )}
          {assime && <StatWidget label="Assimé" icon={IconBuildingStore} tone="primary" value={nf.format(assime.live_products)} hint="annonces en ligne" />}
          {certified && <StatWidget label="Pokou certifié" icon={IconCertificate} tone="gold" value={nf.format(certified.active)} hint="abonnements actifs" />}
          {groups !== undefined && <StatWidget label="Groupes" icon={IconUsersGroup} tone="info" value={nf.format(groups)} hint="groupes et communautés" />}
        </div>
      )}

      {(activity || queueItems.length > 0 || queues.error) && (
        <div className="grid grid-cols-1 gap-4 @5xl/main:grid-cols-3">
          {activity && (
            <ChartCard className={queueItems.length > 0 ? "@5xl/main:col-span-2" : "@5xl/main:col-span-3"} title="Activité" description="Messages envoyés et inscriptions, par jour"
              action={
                <ToggleGroup type="single" value={days} onValueChange={(v) => v && setDays(v)} variant="outline">
                  <ToggleGroupItem value="90">3 mois</ToggleGroupItem>
                  <ToggleGroupItem value="30">30 jours</ToggleGroupItem>
                  <ToggleGroupItem value="7">7 jours</ToggleGroupItem>
                </ToggleGroup>
              }>
              <ChartContainer config={chartConfig} className="aspect-auto h-[300px] w-full">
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
                  <XAxis dataKey="date" tickLine={false} axisLine={false} tickMargin={8} minTickGap={32}
                    tickFormatter={(v) => new Date(v).toLocaleDateString("fr-FR", { day: "numeric", month: "short" })} />
                  <ChartTooltip cursor={false} content={
                    <ChartTooltipContent indicator="dot"
                      labelFormatter={(v) => new Date(v).toLocaleDateString("fr-FR", { day: "numeric", month: "long" })} />
                  } />
                  <Area dataKey="group" type="monotone" fill="url(#fill-group)" stroke="var(--color-group)" stackId="m" />
                  <Area dataKey="direct" type="monotone" fill="url(#fill-direct)" stroke="var(--color-direct)" stackId="m" />
                  <Area dataKey="signups" type="monotone" fill="url(#fill-signups)" stroke="var(--color-signups)" />
                  <ChartLegend content={<ChartLegendContent />} />
                </AreaChart>
              </ChartContainer>
            </ChartCard>
          )}
          {(queueItems.length > 0 || queues.error) && (
            <ChartCard title="À traiter" description="Les files d'attente qui demandent une décision de l'équipe">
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

      {(honam || (users && messages)) && (
        <div className="grid grid-cols-1 gap-4 @xl/main:grid-cols-2">
          {honam && (
            <ChartCard title="Commandes Honam" description="Répartition par statut">
              <div className="grid gap-4">
                {Object.entries(honam.orders_by_status).map(([status, n]) => (
                  <ProgressRow key={status} label={STATUS_LABELS[status] ?? status} value={n} total={honamTotal} />
                ))}
                {honamTotal === 0 && <p className="text-sm text-muted-foreground">Aucune commande.</p>}
              </div>
            </ChartCard>
          )}
          {users && messages && (
            <ChartCard title="Communauté" description="Répartition de l'activité">
              <div className="grid gap-4">
                <ProgressRow label="Utilisateurs actifs sur 7 jours" value={users.active_7d} total={users.total} />
                <ProgressRow label="Messages de groupe" value={messages.group} total={messages.direct + messages.group}
                  display={`${nf.format(messages.group)} sur ${nf.format(messages.direct + messages.group)}`} />
              </div>
            </ChartCard>
          )}
        </div>
      )}
    </ConsoleShell>
  )
}
