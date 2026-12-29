"use client"

import * as React from "react"
import { toast } from "sonner"

import { Button } from "@/components/ui/button"
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { api } from "@/lib/api"

/** Une tuile chiffrée de la vue d'ensemble (Djembé, Grocery). */
export function Stat({ label, value, hint }: { label: string; value: React.ReactNode; hint?: string }) {
  return (
    <Card className="gap-1 py-4">
      <CardHeader className="px-4">
        <CardDescription>{label}</CardDescription>
        <CardTitle className="text-2xl tabular-nums">{value}</CardTitle>
      </CardHeader>
      {hint && <CardContent className="px-4 text-xs text-muted-foreground">{hint}</CardContent>}
    </Card>
  )
}

/** Un geste tracé (versement, remboursement…) : la référence du
 *  prestataire est demandée, puis l'appel part ; le journal d'audit le garde. */
export function TracedAction({ label, path, body, placeholder = "Référence du prestataire", onDone, field = "reference", disabled }: {
  label: string
  path: string
  body?: Record<string, unknown>
  placeholder?: string
  onDone: () => void
  field?: string
  disabled?: boolean
}) {
  const [value, setValue] = React.useState("")
  const [busy, setBusy] = React.useState(false)
  const run = async () => {
    if (value.trim().length < 2) {
      toast.error("Indiquez la référence (2 caractères au moins).")
      return
    }
    setBusy(true)
    try {
      await api(path, { method: "POST", body: { ...(body ?? {}), [field]: value.trim() } })
      toast.success("Enregistré.")
      setValue("")
      onDone()
    } catch (e) {
      toast.error((e as Error).message)
    } finally {
      setBusy(false)
    }
  }
  return (
    <div className="flex min-w-64 items-center gap-2">
      <Input className="h-8" placeholder={placeholder} value={value} onChange={(e) => setValue(e.target.value)} disabled={disabled || busy} />
      <Button size="sm" onClick={run} disabled={disabled || busy}>{label}</Button>
    </div>
  )
}

export const ESCROW_LABELS: Record<string, string> = {
  NONE: "—",
  HELD: "Retenu",
  RELEASED: "Versé",
  REFUND_PENDING: "À rembourser",
  REFUNDED: "Remboursé",
}
