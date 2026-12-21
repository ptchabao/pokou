"use client"

import * as React from "react"
import Link from "next/link"
import { useRouter } from "next/navigation"
import { IconHome } from "@tabler/icons-react"

import { AppSidebar } from "@/components/app-sidebar"
import { SiteHeader } from "@/components/site-header"
import { SidebarInset, SidebarProvider } from "@/components/ui/sidebar"
import { Alert, AlertDescription, AlertTitle } from "@/components/ui/alert"
import { Breadcrumb, BreadcrumbItem, BreadcrumbLink, BreadcrumbList, BreadcrumbPage, BreadcrumbSeparator } from "@/components/ui/breadcrumb"
import { useAuth } from "@/lib/auth"

/** Coquille de toutes les pages : garde d'accès, barre latérale, en-tête. */
export function ConsoleShell({
  title,
  permission,
  actions,
  children,
}: {
  title: string
  permission: string
  actions?: React.ReactNode
  children: React.ReactNode
}) {
  const { me, loading, can } = useAuth()
  const router = useRouter()
  React.useEffect(() => {
    if (!loading && !me) router.replace("/login/")
  }, [loading, me, router])
  if (loading || !me) {
    return <div className="p-10 text-sm text-muted-foreground">Chargement…</div>
  }
  return (
    <SidebarProvider
      style={
        {
          "--sidebar-width": "290px",
        } as React.CSSProperties
      }
    >
      <SiteHeader />
      <AppSidebar />
      <SidebarInset className="min-w-0 pt-(--header-h)">
        <div className="@container/main flex flex-1 flex-col px-4 pt-[30px] pb-8 lg:px-[30px]">
          <div className="mb-[30px] flex flex-wrap items-center justify-between gap-3">
            <h3 className="text-[24px] leading-tight font-semibold">{title}</h3>
            <Breadcrumb>
              <BreadcrumbList className="text-[13px] font-medium tracking-[1px]">
                <BreadcrumbItem>
                  <BreadcrumbLink asChild>
                    <Link href="/dashboard/" aria-label="Accueil" className="text-primary"><IconHome className="size-4" /></Link>
                  </BreadcrumbLink>
                </BreadcrumbItem>
                <BreadcrumbSeparator />
                <BreadcrumbItem>
                  <BreadcrumbPage className="text-[#717171]">{title}</BreadcrumbPage>
                </BreadcrumbItem>
              </BreadcrumbList>
            </Breadcrumb>
          </div>
          {actions && <div className="mb-5 flex flex-wrap items-center justify-end gap-2">{actions}</div>}
          <div className="flex flex-1 flex-col gap-[30px]">
            {can(permission) ? (
              children
            ) : (
              <Alert variant="destructive">
                <AlertTitle>Accès refusé</AlertTitle>
                <AlertDescription>
                  Ton rôle ({me.role_label}) ne donne pas accès à cette page.
                </AlertDescription>
              </Alert>
            )}
          </div>
        </div>
      </SidebarInset>
    </SidebarProvider>
  )
}
