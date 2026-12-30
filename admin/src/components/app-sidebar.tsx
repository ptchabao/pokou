"use client"

import * as React from "react"
import Link from "next/link"
import { usePathname } from "next/navigation"
import {
  IconActivityHeartbeat,
  IconMailForward,
  IconBriefcase,
  IconBuildingStore,
  IconScale,
  IconCertificate,
  IconChevronDown,
  IconChevronRight,
  IconCreditCard,
  IconDashboard,
  IconDeviceMobileMessage,
  IconFirstAidKit,
  IconFlag,
  IconHistory,
  IconLifebuoy,
  IconMap,
  IconMovie,
  IconPigMoney,
  IconPuzzle,
  IconPlane,
  IconSettings,
  IconSettings2,
  IconShieldLock,
  IconShoppingCart,
  IconSpeakerphone,
  IconStethoscope,
  IconTruckDelivery,
  IconTicket,
  IconUsers,
  IconWorld,
} from "@tabler/icons-react"

import { useAuth } from "@/lib/auth"
import { PROJECT_MENU } from "@/lib/projects"
import { Sidebar, useSidebar } from "@/components/ui/sidebar"
import { Avatar, AvatarFallback } from "@/components/ui/avatar"
import { Badge } from "@/components/ui/badge"
type SubItem = { title: string; url: string; perm?: string; group?: string }
type NavItem = { title: string; url: string; icon: React.ComponentType<{ className?: string }>; perm: string; items?: SubItem[] }

/** La navigation, filtrée par les permissions du rôle (RBAC). Chaque module
 *  a ses pages : les sous-menus remplacent les onglets. */
export const NAV: { group: string; items: NavItem[] }[] = [
  { group: "Pilotage", items: [
    { title: "Tableau de bord", url: "/dashboard/", icon: IconDashboard, perm: "dashboard.view" },
    { title: "Pilotage Mahizu", url: "/pilotage/", icon: IconActivityHeartbeat, perm: "pilotage.view" },
  ] },
  { group: "Communauté", items: [
    { title: "Utilisateurs", url: "/users/", icon: IconUsers, perm: "users.view" },
    { title: "Codes de connexion", url: "/codes/", icon: IconDeviceMobileMessage, perm: "otp.view" },
    { title: "Inscriptions du site", url: "/inscriptions/", icon: IconMailForward, perm: "users.view" },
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
      { title: "Dossiers", url: "/honam/dossiers/" },
      { title: "Liste d'attente", url: "/honam/liste-attente/", perm: "honam.manage" },
    ] },
    { title: "Honam Médecin", url: "/medecin/", icon: IconStethoscope, perm: "medecin.view", items: [
      { title: "Médecins", url: "/medecin/" },
      { title: "Rendez-vous", url: "/medecin/rendez-vous/" },
      { title: "Abonnements", url: "/medecin/abonnements/" },
    ]},
    { title: "Honam Livraison", url: "/livraison/", icon: IconTruckDelivery, perm: "livraison.view", items: [
      { title: "Envois", url: "/livraison/" },
      { title: "Séquestres", url: "/livraison/sequestres/" },
      { title: "Versements", url: "/livraison/versements/" },
      { title: "Incidents", url: "/livraison/incidents/" },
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
      { title: "Pièces d'identité", url: "/certified/identites/" },
      { title: "Abonnements", url: "/certified/abonnements/" },
    ] },
    { title: "Tinda", url: "/tinda/", icon: IconPlane, perm: "tinda.view" },
    { title: "Djembé", url: "/djembe/", icon: IconTicket, perm: "djembe.view" },
    { title: "Grocery", url: "/grocery/", icon: IconShoppingCart, perm: "grocery.view" },
    { title: "Modules", url: "/modules/", icon: IconPuzzle, perm: "modules.manage" },
    { title: "Bannières", url: "/banners/", icon: IconSpeakerphone, perm: "banners.view" },
    { title: "Griot", url: "/griot/", icon: IconMovie, perm: "griot.view" },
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
    { title: "Paiements", url: "/paiements/", icon: IconCreditCard, perm: "settings.manage" },
    { title: "Google Maps", url: "/cartes/", icon: IconMap, perm: "maps.manage" },
    { title: "Réglages système", url: "/settings/", icon: IconSettings, perm: "settings.manage" },
    { title: "Journal d'audit", url: "/audit/", icon: IconHistory, perm: "audit.view" },
  ] },
]

const norm = (p?: string | null) => (p ?? "/").replace(/\/?$/, "/")

/** Bloc profil en tête de barre (« sidebar-user » de Viho) : avatar rond à
 *  bordure teintée, pastille, nom, rôle et deux compteurs tirés du compte. */
function SidebarUser({ pages }: { pages: number }) {
  const { me } = useAuth()
  const initials = (me?.full_name ?? "P")
    .split(" ")
    .slice(0, 2)
    .map((w) => w[0]?.toUpperCase())
    .join("")
  const name = me?.full_name ?? me?.email ?? me?.phone ?? "Pokou"
  return (
    <div className="relative shrink-0 border-b px-[30px] pt-[30px] pb-[26px] text-center">
      <Link href="/account/" aria-label="Mon profil" className="absolute top-[30px] right-[35px] text-primary hover:opacity-70">
        <IconSettings2 className="size-[18px]" />
      </Link>
      <Avatar className="mx-auto size-[90px] border-[10px] border-primary/20">
        <AvatarFallback className="bg-primary text-[26px] font-semibold text-primary-foreground">{initials}</AvatarFallback>
      </Avatar>
      <div className="absolute inset-x-0 top-[95px] mx-auto w-fit">
        <Badge className="rounded-[3px] px-1.5 pt-[4px] pb-[3px] text-[11px] shadow-[0_7px_10px_rgb(164_81_42/30%)]">{me?.role_label ?? "Console"}</Badge>
      </div>
      <h6 className="mt-[18px] truncate text-[14px] font-semibold">{name}</h6>
      <p className="mb-0 truncate text-[13px] text-[#999]">{me?.email ?? me?.phone ?? "Console d’administration"}</p>
      <ul className="mt-[15px] flex justify-around">
        <li className="relative">
          <span className="font-semibold tracking-[0.05em]">{pages}</span>
          <p className="-mb-[5px] text-[12px] text-[#999]">Pages</p>
        </li>
        <li className="relative before:absolute before:top-[15px] before:-left-[14px] before:h-[15px] before:w-0.5 before:bg-border">
          <span className="font-semibold tracking-[0.05em]">{me?.permissions.length ?? 0}</span>
          <p className="-mb-[5px] text-[12px] text-[#999]">Droits</p>
        </li>
      </ul>
    </div>
  )
}

const LINK =
  "relative flex w-full items-center rounded-[10px] px-[15px] py-[10px] text-left text-[14px] font-semibold text-[#222] transition-all duration-500 hover:bg-primary hover:text-[#f6e8df] [&>svg]:mr-[15px] [&>svg]:size-4 [&>svg]:shrink-0 [&>svg]:stroke-[2.5px] [&>svg]:hover:text-[#f6e8df] data-[active=true]:bg-primary data-[active=true]:text-[#f6e8df] data-[active=true]:[&>svg]:text-[#f6e8df]"

function NavEntry({ item, pathname, can }: { item: NavItem; pathname: string; can: (p: string) => boolean }) {
  const inModule = pathname.startsWith(item.url)
  const subs = item.items?.filter((s) => !s.perm || can(s.perm))
  const [open, setOpen] = React.useState(inModule)
  const hasSubs = !!subs && subs.length > 0
  if (!hasSubs) {
    return (
      <li className="px-5">
        <Link href={item.url} data-active={inModule} className={LINK}>
          <item.icon />
          <span>{item.title}</span>
        </Link>
      </li>
    )
  }
  return (
    <li className="px-5">
      <button type="button" aria-expanded={open} data-active={open} onClick={() => setOpen((o) => !o)} className={LINK}>
        <item.icon />
        <span>{item.title}</span>
        {open
          ? <IconChevronDown className="absolute top-[13px] right-[15px] size-[14px] text-current" />
          : <IconChevronRight className="absolute top-[13px] right-[15px] size-[14px] text-foreground" />}
      </button>
      {open && (
        <ul className="pb-1">
          {subs.map((sub, idx) => {
            const active = pathname === norm(sub.url)
            return (
              <li key={sub.url}>
                {sub.group && sub.group !== subs[idx - 1]?.group && (
                  <div className="pt-2.5 pr-[25px] pb-0.5 pl-[45px] text-[10px] font-semibold tracking-wider text-[#999] uppercase">{sub.group}</div>
                )}
                <Link href={sub.url} data-active={active}
                  className="relative block py-2 pr-[25px] pl-[45px] text-[13px] tracking-[0.08em] text-[#717171] transition-colors before:absolute before:top-1/2 before:left-[27px] before:size-[5px] before:-translate-y-1/2 before:rounded-full before:bg-[#ccc] hover:text-primary data-[active=true]:text-primary data-[active=true]:before:bg-primary">
                  {sub.title}
                </Link>
              </li>
            )
          })}
        </ul>
      )}
    </li>
  )
}

export function AppSidebar(props: React.ComponentProps<typeof Sidebar>) {
  const { can } = useAuth()
  const pathname = norm(usePathname())
  const { setOpenMobile } = useSidebar()
  React.useEffect(() => setOpenMobile(false), [pathname, setOpenMobile])
  const sections = NAV.map((s) => ({ ...s, items: s.items.filter((i) => can(i.perm)) })).filter((s) => s.items.length > 0)
  const pages = sections.reduce((n, s) => n + s.items.length, 0)
  return (
    <Sidebar collapsible="offcanvas" className="top-(--header-h) h-[calc(100svh-var(--header-h))]! border-r! bg-sidebar" {...props}>
      <SidebarUser pages={pages} />
      <nav className="min-h-0 flex-1 overflow-y-auto pb-[15px] [scrollbar-width:thin]">
        <ul>
          {sections.map((section) => (
            <React.Fragment key={section.group}>
              <li className="px-5">
                <div className="mt-[15px] mb-[15px] truncate border-b pb-[10px]">
                  <h6 className="text-[18px] font-semibold text-primary">{section.group}</h6>
                </div>
              </li>
              {section.items.map((item) => (
                <NavEntry key={item.url} item={item} pathname={pathname} can={can} />
              ))}
            </React.Fragment>
          ))}
        </ul>
      </nav>
    </Sidebar>
  )
}
