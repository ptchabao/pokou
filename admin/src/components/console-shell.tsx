"use client"

import * as React from "react"
import Link from "next/link"
import { useRouter } from "next/navigation"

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
          "--sidebar-width": "255px",
        } as React.CSSProperties
      }
    >
      <AppSidebar />
      <SidebarInset>
        <SiteHeader />
        <div className="@container/main flex flex-1 flex-col gap-5 p-4 lg:p-6">
          <div className="flex flex-wrap items-end justify-between gap-3">
            <div className="grid gap-1">
              <h1 className="text-2xl leading-tight font-semibold">{title}</h1>
              <Breadcrumb>
                <BreadcrumbList className="text-xs">
                  <BreadcrumbItem>
                    <BreadcrumbLink asChild><Link href="/dashboard/">Pokou</Link></BreadcrumbLink>
                  </BreadcrumbItem>
                  <BreadcrumbSeparator />
                  <BreadcrumbItem>
                    <BreadcrumbPage className="text-primary">{title}</BreadcrumbPage>
                  </BreadcrumbItem>
                </BreadcrumbList>
              </Breadcrumb>
            </div>
            {actions && <div className="flex items-center gap-2">{actions}</div>}
          </div>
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
      </SidebarInset>
    </SidebarProvider>
  )
}
