"use client"

import * as React from "react"
import { useRouter } from "next/navigation"

import { api, ApiError, setToken } from "@/lib/api"
import { useAuth } from "@/lib/auth"
import { Button } from "@/components/ui/button"
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Alert, AlertDescription } from "@/components/ui/alert"
import { Illustration } from "@/components/illustration"

/** Connexion de l'équipe : e-mail et mot de passe de la console, jamais le
 * numéro de téléphone de l'app. */
export default function LoginPage() {
  const router = useRouter()
  const { refresh } = useAuth()
  const [email, setEmail] = React.useState("")
  const [password, setPassword] = React.useState("")
  const [busy, setBusy] = React.useState(false)
  const [error, setError] = React.useState<string | null>(null)

  async function submit(e: React.FormEvent) {
    e.preventDefault()
    setBusy(true)
    setError(null)
    try {
      const r = await api<{ access_token: string }>("/admin/auth/login", {
        body: { email: email.trim(), password },
      })
      setToken(r.access_token)
      await refresh()
      router.replace("/dashboard/")
    } catch (err) {
      setToken(null)
      setError(err instanceof ApiError && err.status === 403
        ? "Ce compte n'a pas accès à la console."
        : (err as Error).message)
    } finally {
      setBusy(false)
    }
  }

  return (
    <div className="relative flex min-h-svh flex-col items-center justify-center gap-6 overflow-hidden bg-background p-4">
      <div className="pointer-events-none absolute -top-40 -right-32 size-[28rem] rounded-full bg-primary/10" />
      <div className="pointer-events-none absolute -bottom-48 -left-32 size-[30rem] rounded-full bg-chart-2/15" />
      <Illustration name="login" className="relative hidden h-40 sm:block" />
      <div className="relative w-full max-w-md">
        <Card className="w-full gap-5 px-2 py-8 sm:px-6">
          <CardHeader className="justify-items-center text-center">
            <div className="mb-2 flex size-12 items-center justify-center rounded-xl bg-primary text-xl font-bold text-primary-foreground shadow-[0_8px_18px_-6px_var(--primary)]">
              P
            </div>
            <CardTitle className="text-2xl">Console Pokou</CardTitle>
            <CardDescription>Connecte-toi avec ton e-mail d&apos;équipe et ton mot de passe.</CardDescription>
          </CardHeader>
          <CardContent>
            <form onSubmit={submit} className="flex flex-col gap-4">
              <div className="grid gap-2">
                <Label htmlFor="email">E-mail</Label>
                <Input id="email" type="email" autoFocus autoComplete="username"
                  value={email} onChange={(e) => setEmail(e.target.value)} required />
              </div>
              <div className="grid gap-2">
                <Label htmlFor="password">Mot de passe</Label>
                <Input id="password" type="password" autoComplete="current-password"
                  value={password} onChange={(e) => setPassword(e.target.value)} required />
              </div>
              {error && (
                <Alert variant="destructive">
                  <AlertDescription>{error}</AlertDescription>
                </Alert>
              )}
              <Button type="submit" disabled={busy}>{busy ? "Un instant…" : "Se connecter"}</Button>
              <p className="text-center text-xs text-muted-foreground">
                Mot de passe perdu ? Un super-administrateur peut t&apos;en donner un nouveau.
              </p>
            </form>
          </CardContent>
        </Card>
      </div>
      <p className="relative text-center text-xs text-muted-foreground">Chaque action est tracée dans le journal d&apos;audit.</p>
    </div>
  )
}
