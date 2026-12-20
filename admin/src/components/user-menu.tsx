"use client"

import * as React from "react"
import Link from "next/link"
import { IconChevronDown, IconKey, IconLogout, IconUserCircle } from "@tabler/icons-react"

import { useAuth } from "@/lib/auth"
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuGroup,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
} from "@/components/ui/dropdown-menu"
import { Avatar, AvatarFallback } from "@/components/ui/avatar"
import { PasswordDialog } from "@/components/password-dialog"

/** Le compte connecté (bloc « nav-user » de shadcn) : profil, mot de passe,
 *  déconnexion. */
export function UserMenu() {
  const { me, logout } = useAuth()
  const [passwordOpen, setPasswordOpen] = React.useState(false)
  const initials = (me?.full_name ?? "P")
    .split(" ")
    .slice(0, 2)
    .map((w) => w[0]?.toUpperCase())
    .join("")
  const name = me?.full_name ?? me?.email ?? me?.phone ?? ""
  return (
    <>
        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <button type="button" className="flex items-center gap-2 rounded-lg p-1 pr-2 text-left outline-none hover:bg-accent focus-visible:ring-2 focus-visible:ring-ring data-[state=open]:bg-accent">
              <Avatar className="size-9 rounded-full">
                <AvatarFallback className="rounded-full bg-primary text-primary-foreground">{initials}</AvatarFallback>
              </Avatar>
              <div className="hidden leading-tight sm:grid">
                <span className="max-w-40 truncate text-sm font-semibold">{name}</span>
                <span className="max-w-40 truncate text-xs text-muted-foreground">{me?.role_label}</span>
              </div>
              <IconChevronDown className="hidden size-4 text-muted-foreground sm:block" />
            </button>
          </DropdownMenuTrigger>
          <DropdownMenuContent className="min-w-56 rounded-lg" side="bottom" align="end" sideOffset={4}>
            <DropdownMenuLabel className="p-0 font-normal">
              <div className="flex items-center gap-2 px-1 py-1.5 text-left text-sm">
                <Avatar className="size-8 rounded-lg">
                  <AvatarFallback className="rounded-lg">{initials}</AvatarFallback>
                </Avatar>
                <div className="grid flex-1 text-left text-sm leading-tight">
                  <span className="truncate font-medium">{name}</span>
                  <span className="truncate text-xs text-muted-foreground">{me?.email}</span>
                </div>
              </div>
            </DropdownMenuLabel>
            <DropdownMenuSeparator />
            <DropdownMenuGroup>
              <DropdownMenuItem asChild>
                <Link href="/account/"><IconUserCircle />Mon profil</Link>
              </DropdownMenuItem>
              <DropdownMenuItem onSelect={() => setPasswordOpen(true)}>
                <IconKey />Changer mon mot de passe
              </DropdownMenuItem>
            </DropdownMenuGroup>
            <DropdownMenuSeparator />
            <DropdownMenuItem onSelect={logout}>
              <IconLogout />Se déconnecter
            </DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>
        <PasswordDialog open={passwordOpen} onOpenChange={setPasswordOpen} />
    </>
  )
}
