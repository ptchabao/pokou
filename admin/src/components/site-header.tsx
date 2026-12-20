"use client"

import * as React from "react"
import Link from "next/link"
import { useRouter } from "next/navigation"
import { IconBell, IconSearch } from "@tabler/icons-react"

import { NAV } from "@/components/app-sidebar"
import { UserMenu } from "@/components/user-menu"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Separator } from "@/components/ui/separator"
import { SidebarTrigger } from "@/components/ui/sidebar"
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
} from "@/components/ui/dropdown-menu"
import { useApi, useAuth } from "@/lib/auth"

type Queue = { key: string; label: string; count: number; urgent: number; href: string }

/** Recherche de page : filtre les entrées de la navigation autorisées au rôle. */
function PageSearch() {
  const { can } = useAuth()
  const router = useRouter()
  const [q, setQ] = React.useState("")
  const [open, setOpen] = React.useState(false)
  const pages = React.useMemo(
    () =>
      NAV.flatMap((g) =>
        g.items
          .filter((i) => can(i.perm))
          .flatMap((i) => [
            { title: i.title, url: i.url, group: g.group },
            ...(i.items ?? []).filter((s) => !s.perm || can(s.perm)).map((s) => ({ title: `${i.title} · ${s.title}`, url: s.url, group: g.group })),
          ])
      ),
    [can]
  )
  const needle = q.trim().toLowerCase()
  const hits = needle ? pages.filter((p) => p.title.toLowerCase().includes(needle)).slice(0, 7) : []
  function go(url: string) {
    setQ("")
    setOpen(false)
    router.push(url)
  }
  return (
    <div className="relative hidden w-full max-w-sm md:block">
      <IconSearch className="pointer-events-none absolute top-1/2 left-3 size-4 -translate-y-1/2 text-muted-foreground" />
      <input
        value={q}
        onChange={(e) => { setQ(e.target.value); setOpen(true) }}
        onFocus={() => setOpen(true)}
        onBlur={() => setTimeout(() => setOpen(false), 120)}
        onKeyDown={(e) => { if (e.key === "Enter" && hits[0]) go(hits[0].url) }}
        placeholder="Aller à une page…"
        aria-label="Rechercher une page"
        className="h-10 w-full rounded-full border border-transparent bg-muted pr-4 pl-9 text-sm outline-none placeholder:text-muted-foreground focus:border-ring focus:bg-card"
      />
      {open && hits.length > 0 && (
        <ul className="absolute top-12 z-30 w-full overflow-hidden rounded-lg border bg-popover py-1 shadow-card">
          {hits.map((h) => (
            <li key={h.url}>
              <button type="button" onMouseDown={() => go(h.url)} className="flex w-full items-center justify-between gap-2 px-3 py-2 text-left text-sm hover:bg-accent">
                <span className="truncate">{h.title}</span>
                <span className="shrink-0 text-xs text-muted-foreground">{h.group}</span>
              </button>
            </li>
          ))}
        </ul>
      )}
    </div>
  )
}

/** Cloche : les files d'attente qui demandent une décision. */
function Notifications() {
  const { can } = useAuth()
  const queues = useApi<{ items: Queue[] }>(can("dashboard.view") ? "/admin/queues" : null)
  const pending = (queues.data?.items ?? []).filter((q) => q.count > 0)
  const total = pending.reduce((a, q) => a + q.count, 0)
  // Le serveur ne renvoie que les files permises au rôle : aucune file, pas de cloche.
  if (!can("dashboard.view") || (queues.data && queues.data.items.length === 0)) return null
  return (
    <DropdownMenu>
      <DropdownMenuTrigger asChild>
        <Button variant="ghost" size="icon" className="relative rounded-full" aria-label="Notifications">
          <IconBell className="size-5" />
          {total > 0 && <span className="absolute top-1.5 right-1.5 size-2.5 rounded-full bg-destructive ring-2 ring-card" />}
        </Button>
      </DropdownMenuTrigger>
      <DropdownMenuContent align="end" className="w-80 max-w-[calc(100vw-2rem)] rounded-lg">
        <DropdownMenuLabel className="flex items-center justify-between">
          À traiter
          {total > 0 && <Badge>{total}</Badge>}
        </DropdownMenuLabel>
        <DropdownMenuSeparator />
        {pending.length === 0 && <p className="px-2 py-3 text-sm text-muted-foreground">Rien en attente.</p>}
        {pending.map((q) => (
          <DropdownMenuItem key={q.key} asChild>
            <Link href={q.href} className="flex justify-between gap-2">
              <span className="truncate">{q.label}</span>
              <span className="flex items-center gap-1.5">
                {q.urgent > 0 && <Badge variant="destructive">{q.urgent} en retard</Badge>}
                <Badge variant="outline">{q.count}</Badge>
              </span>
            </Link>
          </DropdownMenuItem>
        ))}
      </DropdownMenuContent>
    </DropdownMenu>
  )
}

/** Barre supérieure à la Viho : menu, recherche, notifications, profil. */
export function SiteHeader() {
  return (
    <header className="sticky top-0 z-20 flex h-16 shrink-0 items-center gap-3 bg-card px-4 shadow-header lg:px-6">
      <SidebarTrigger className="-ml-1" />
      <Separator orientation="vertical" className="mx-1 data-[orientation=vertical]:h-5" />
      <PageSearch />
      <div className="ml-auto flex items-center gap-1 sm:gap-2">
        <Notifications />
        <UserMenu />
      </div>
    </header>
  )
}
