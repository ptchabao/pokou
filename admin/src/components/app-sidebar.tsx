"use client"

import * as React from "react"
import Link from "next/link"
import { usePathname } from "next/navigation"
import {
  IconBuildingBank,
  IconBuildingStore,
  IconBuildingWarehouse,
  IconBook2,
  IconReceipt2,
  IconReceiptTax,
  IconScale,
  IconCalculator,
  IconGavel,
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
type SubItem = { title: string; url: string; perm?: string }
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
  { group: "Comptabilité", items: [
    { title: "Paramétrage et référentiels", url: "/accounting/plan-comptable/", icon: IconBook2, perm: "accounting.view", items: [
      { title: "Plan comptable", url: "/accounting/plan-comptable/" },
      { title: "Paramétrage comptable", url: "/accounting/parametrage/" },
      { title: "Tiers", url: "/accounting/tiers/" },
    ] },
    { title: "Opérations commerciales", url: "/accounting/ventes/", icon: IconReceipt2, perm: "accounting.view", items: [
      { title: "Ventes et facturation", url: "/accounting/ventes/" },
      { title: "Achats et fournisseurs", url: "/accounting/achats/" },
      { title: "Créances et dettes", url: "/accounting/creances-dettes/" },
    ] },
    { title: "Comptabilité générale", url: "/accounting/ecritures/", icon: IconScale, perm: "accounting.view", items: [
      { title: "Écritures", url: "/accounting/ecritures/" },
      { title: "Journaux et grand livre", url: "/accounting/journaux/" },
      { title: "Balance et lettrage", url: "/accounting/balance/" },
      { title: "Rapprochement bancaire", url: "/accounting/rapprochement/" },
    ] },
    { title: "Trésorerie et financements", url: "/accounting/tresorerie/", icon: IconBuildingBank, perm: "accounting.view", items: [
      { title: "Trésorerie et caisses", url: "/accounting/tresorerie/" },
      { title: "Emprunts et financements", url: "/accounting/emprunts/" },
      { title: "Multidevise", url: "/accounting/multidevise/" },
    ] },
    { title: "Actifs et stocks", url: "/accounting/immobilisations/", icon: IconBuildingWarehouse, perm: "accounting.view", items: [
      { title: "Immobilisations", url: "/accounting/immobilisations/" },
      { title: "Stocks", url: "/accounting/stocks/" },
    ] },
    { title: "Fiscalité et conformité", url: "/accounting/fiscalite/", icon: IconReceiptTax, perm: "accounting.view", items: [
      { title: "Fiscalité", url: "/accounting/fiscalite/" },
      { title: "Conformité", url: "/accounting/conformite/" },
    ] },
    { title: "Clôture et états financiers", url: "/accounting/clotures/", icon: IconCalculator, perm: "accounting.view", items: [
      { title: "Clôtures", url: "/accounting/clotures/" },
      { title: "États financiers", url: "/accounting/etats-financiers/" },
      { title: "Analytique et contrôle de gestion", url: "/accounting/analytique/" },
    ] },
    { title: "Gouvernance et pilotage", url: "/accounting/pieces/", icon: IconGavel, perm: "accounting.view", items: [
      { title: "Pièces justificatives", url: "/accounting/pieces/" },
      { title: "Audit et contrôle interne", url: "/accounting/audit/" },
      { title: "Reporting et analyse", url: "/accounting/reporting/" },
      { title: "Assistant comptable", url: "/accounting/assistant/" },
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
                              {subs.map((sub) => (
                                <SidebarMenuSubItem key={sub.url}>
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
