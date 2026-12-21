"use client"

import * as React from "react"
import Link from "next/link"
import { usePathname } from "next/navigation"
import {
  IconBriefcase,
  IconBuildingStore,
  IconScale,
  IconCertificate,
  IconChevronRight,
  IconDashboard,
  IconFirstAidKit,
  IconFlag,
  IconHistory,
  IconLifebuoy,
  IconPigMoney,
  IconPuzzle,
  IconSettings,
  IconShieldLock,
  IconSpeakerphone,
  IconUsers,
  IconWorld,
} from "@tabler/icons-react"

import { useAuth } from "@/lib/auth"
import { PROJECT_MENU } from "@/lib/projects"
import {
  Sidebar,
  SidebarContent,
  SidebarGroup,
  SidebarGroupContent,
  SidebarGroupLabel,
  SidebarHeader,
  SidebarMenu,
  SidebarMenuButton,
  SidebarMenuItem,
  SidebarMenuSub,
  SidebarMenuSubButton,
  SidebarMenuSubItem,
  SidebarRail,
} from "@/components/ui/sidebar"
import { Collapsible, CollapsibleContent, CollapsibleTrigger } from "@/components/ui/collapsible"
type SubItem = { title: string; url: string; perm?: string; group?: string }
type NavItem = { title: string; url: string; icon: React.ComponentType<{ className?: string }>; perm: string; items?: SubItem[] }

/** La navigation, filtrée par les permissions du rôle (RBAC). Chaque module
 *  a ses pages : les sous-menus remplacent les onglets. */
export const NAV: { group: string; items: NavItem[] }[] = [
  { group: "Pilotage", items: [
    { title: "Tableau de bord", url: "/dashboard/", icon: IconDashboard, perm: "dashboard.view" },
  ] },
  { group: "Communauté", items: [
    { title: "Utilisateurs", url: "/users/", icon: IconUsers, perm: "users.view" },
    { title: "Signalements", url: "/reports/", icon: IconFlag, perm: "reports.view", items: [
      { title: "À traiter", url: "/reports/" },
      { title: "Sanctionnés", url: "/reports/sanctionnes/" },
      { title: "Classés", url: "/reports/classes/" },
      { title: "Tous", url: "/reports/tous/" },
    ] },
    { title: "Support", url: "/support/", icon: IconLifebuoy, perm: "reports.view", items: [
      { title: "À traiter", url: "/support/" },
      { title: "Répondues", url: "/support/repondues/" },
      { title: "Closes", url: "/support/closes/" },
      { title: "Toutes", url: "/support/toutes/" },
    ] },
  ] },
  { group: "Services", items: [
    { title: "Kory", url: "/kory/", icon: IconPigMoney, perm: "kory.view" },
    { title: "Honam", url: "/honam/", icon: IconFirstAidKit, perm: "honam.view", items: [
      { title: "Commandes", url: "/honam/" },
      { title: "Pharmacies", url: "/honam/officines/" },
      { title: "Coursiers", url: "/honam/coursiers/" },
      { title: "Liste d'attente", url: "/honam/liste-attente/", perm: "honam.manage" },
    ] },
    { title: "Assimé", url: "/assime/", icon: IconBuildingStore, perm: "assime.view", items: [
      { title: "Annonces", url: "/assime/" },
      { title: "Vendeurs", url: "/assime/vendeurs/" },
      { title: "Vérifications", url: "/assime/verifications/" },
      { title: "Mises en avant", url: "/assime/mises-en-avant/" },
      { title: "Publicités", url: "/assime/publicites/" },
      { title: "Avis", url: "/assime/avis/" },
    ] },
    { title: "Pokou certifié", url: "/certified/", icon: IconCertificate, perm: "certified.view", items: [
      { title: "Dossiers Pro", url: "/certified/" },
      { title: "Abonnements", url: "/certified/abonnements/" },
    ] },
    { title: "Modules", url: "/modules/", icon: IconPuzzle, perm: "modules.manage" },
    { title: "Bannières", url: "/banners/", icon: IconSpeakerphone, perm: "banners.view" },
  ] },
  { group: "Gestion", items: [
    { title: "Projets", url: "/projets/", icon: IconBriefcase, perm: "projects.view",
      items: PROJECT_MENU.flatMap((g) => g.items.map((i) => ({ ...i, group: g.group }))) },
    { title: "Comptabilité", url: "/accounting/plan-comptable/", icon: IconScale, perm: "accounting.view", items: [
      { title: "Plan comptable", url: "/accounting/plan-comptable/", group: "Paramétrage et référentiels" },
      { title: "Paramétrage comptable", url: "/accounting/parametrage/", group: "Paramétrage et référentiels" },
      { title: "Tiers", url: "/accounting/tiers/", group: "Paramétrage et référentiels" },
      { title: "Ventes et facturation", url: "/accounting/ventes/", group: "Opérations commerciales" },
      { title: "Achats et fournisseurs", url: "/accounting/achats/", group: "Opérations commerciales" },
      { title: "Créances et dettes", url: "/accounting/creances-dettes/", group: "Opérations commerciales" },
      { title: "Écritures", url: "/accounting/ecritures/", group: "Comptabilité générale" },
      { title: "Journaux et grand livre", url: "/accounting/journaux/", group: "Comptabilité générale" },
      { title: "Balance et lettrage", url: "/accounting/balance/", group: "Comptabilité générale" },
      { title: "Rapprochement bancaire", url: "/accounting/rapprochement/", group: "Comptabilité générale" },
      { title: "Trésorerie et caisses", url: "/accounting/tresorerie/", group: "Trésorerie et financements" },
      { title: "Emprunts et financements", url: "/accounting/emprunts/", group: "Trésorerie et financements" },
      { title: "Multidevise", url: "/accounting/multidevise/", group: "Trésorerie et financements" },
      { title: "Immobilisations", url: "/accounting/immobilisations/", group: "Actifs et stocks" },
      { title: "Stocks", url: "/accounting/stocks/", group: "Actifs et stocks" },
      { title: "Fiscalité", url: "/accounting/fiscalite/", group: "Fiscalité et conformité" },
      { title: "Conformité", url: "/accounting/conformite/", group: "Fiscalité et conformité" },
      { title: "Clôtures", url: "/accounting/clotures/", group: "Clôture et états financiers" },
      { title: "États financiers", url: "/accounting/etats-financiers/", group: "Clôture et états financiers" },
      { title: "Analytique et contrôle de gestion", url: "/accounting/analytique/", group: "Clôture et états financiers" },
      { title: "Pièces justificatives", url: "/accounting/pieces/", group: "Gouvernance et pilotage" },
      { title: "Audit et contrôle interne", url: "/accounting/audit/", group: "Gouvernance et pilotage" },
      { title: "Reporting et analyse", url: "/accounting/reporting/", group: "Gouvernance et pilotage" },
      { title: "Assistant comptable", url: "/accounting/assistant/", group: "Gouvernance et pilotage" },
    ] },
  ] },
  { group: "Administration", items: [
    { title: "Équipe", url: "/team/", icon: IconShieldLock, perm: "team.view", items: [
      { title: "Membres", url: "/team/" },
      { title: "Rôles et permissions", url: "/team/roles/" },
    ] },
    { title: "Pays", url: "/countries/", icon: IconWorld, perm: "countries.view" },
    { title: "Réglages système", url: "/settings/", icon: IconSettings, perm: "settings.manage" },
    { title: "Journal d'audit", url: "/audit/", icon: IconHistory, perm: "audit.view" },
  ] },
]

const norm = (p?: string | null) => (p ?? "/").replace(/\/?$/, "/")

export function AppSidebar(props: React.ComponentProps<typeof Sidebar>) {
  const { can } = useAuth()
  const pathname = norm(usePathname())
  return (
    <Sidebar collapsible="icon" className="shadow-[0_0_11px_rgb(26_22_21/8%)]" {...props}>
      <SidebarHeader className="h-16 justify-center border-b px-4">
        <SidebarMenu>
          <SidebarMenuItem>
            <SidebarMenuButton size="lg" asChild className="hover:bg-transparent">
              <Link href="/dashboard/">
                <div className="flex aspect-square size-9 items-center justify-center rounded-lg bg-primary text-base font-bold text-primary-foreground shadow-[0_6px_14px_-6px_var(--primary)]">
                  P
                </div>
                <div className="grid flex-1 text-left text-sm leading-tight">
                  <span className="truncate text-lg font-bold tracking-tight">Pokou</span>
                  <span className="truncate text-[11px] text-muted-foreground">Console d&apos;administration</span>
                </div>
              </Link>
            </SidebarMenuButton>
          </SidebarMenuItem>
        </SidebarMenu>
      </SidebarHeader>
      <SidebarContent className="px-2 py-2">
        {NAV.map((section) => {
          const items = section.items.filter((i) => can(i.perm))
          if (items.length === 0) return null
          return (
            <SidebarGroup key={section.group}>
              <SidebarGroupLabel className="h-7 text-[11px] font-semibold tracking-[0.08em] text-muted-foreground uppercase">{section.group}</SidebarGroupLabel>
              <SidebarGroupContent>
                <SidebarMenu>
                  {items.map((item) => {
                    const inModule = pathname.startsWith(item.url) || !!item.items?.some((s) => pathname.startsWith(norm(s.url)))
                    const subs = item.items?.filter((s) => !s.perm || can(s.perm))
                    if (!subs || subs.length === 0) {
                      return (
                        <SidebarMenuItem key={item.url}>
                          <SidebarMenuButton asChild tooltip={item.title} isActive={inModule}
                            className="h-10 gap-3 rounded-md px-3 text-[14px] font-semibold tracking-[0.2px] text-sidebar-foreground/85 data-[active=true]:bg-sidebar-accent data-[active=true]:font-semibold data-[active=true]:text-sidebar-primary [&>svg]:size-[18px]">
                            <Link href={item.url}>
                              <item.icon />
                              <span>{item.title}</span>
                            </Link>
                          </SidebarMenuButton>
                        </SidebarMenuItem>
                      )
                    }
                    return (
                      <Collapsible key={item.url} asChild defaultOpen={inModule} className="group/collapsible">
                        <SidebarMenuItem>
                          <CollapsibleTrigger asChild>
                            <SidebarMenuButton tooltip={item.title} isActive={inModule}
                              className="h-10 gap-3 rounded-md px-3 text-[14px] font-semibold tracking-[0.2px] text-sidebar-foreground/85 data-[active=true]:bg-sidebar-accent data-[active=true]:font-semibold data-[active=true]:text-sidebar-primary [&>svg]:size-[18px]">
                              <item.icon />
                              <span>{item.title}</span>
                              <IconChevronRight className="ml-auto transition-transform duration-200 group-data-[state=open]/collapsible:rotate-90" />
                            </SidebarMenuButton>
                          </CollapsibleTrigger>
                          <CollapsibleContent>
                            <SidebarMenuSub className="mx-0 ml-[22px] gap-0.5 border-l-2 border-sidebar-border px-0 py-1 pl-3">
                              {subs.map((sub, idx) => (
                                <SidebarMenuSubItem key={sub.url}>
                                  {sub.group && sub.group !== subs[idx - 1]?.group && (
                                    <div className="px-2 pt-2 pb-0.5 text-[10px] font-semibold tracking-wider text-muted-foreground uppercase">{sub.group}</div>
                                  )}
                                  <SidebarMenuSubButton asChild isActive={pathname === norm(sub.url)}
                                    className="h-8 text-[13px] text-sidebar-foreground/75 data-[active=true]:bg-transparent data-[active=true]:font-semibold data-[active=true]:text-sidebar-primary">
                                    <Link href={sub.url}>
                                      <span>{sub.title}</span>
                                    </Link>
                                  </SidebarMenuSubButton>
                                </SidebarMenuSubItem>
                              ))}
                            </SidebarMenuSub>
                          </CollapsibleContent>
                        </SidebarMenuItem>
                      </Collapsible>
                    )
                  })}
                </SidebarMenu>
              </SidebarGroupContent>
            </SidebarGroup>
          )
        })}
      </SidebarContent>
      <SidebarRail />
    </Sidebar>
  )
}
