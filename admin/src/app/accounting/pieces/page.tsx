"use client"

import * as React from "react"
import { toast } from "sonner"

import { AccPage, Btn, ErrorNote, Field, NativeSelect, P, call } from "@/components/accounting/acc"
import { SimpleTable } from "@/components/simple-table"
import { Input } from "@/components/ui/input"
import { Button } from "@/components/ui/button"
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { ApiError, getToken, when } from "@/lib/api"
import { openMedia } from "@/lib/download"
import { useApi, useAuth } from "@/lib/auth"

type Att = { id: number; media_id: number; filename: string | null; note: string | null; entry_id: number | null; invoice_id: number | null; created_by: string | null; created_at: string }
type Entry = { id: number; number: string | null; label: string; date: string }

/** Dépose un fichier dans le stockage de médias de Pokou (même chemin que les pièces jointes de l'app). */
async function uploadMedia(file: File): Promise<number> {
  const form = new FormData()
  form.append("message_type", file.type.startsWith("image/") ? "IMAGE" : "DOCUMENT")
  form.append("file", file)
  const token = getToken()
  const res = await fetch(`${process.env.NEXT_PUBLIC_API_BASE ?? ""}/api/v1/media/upload`, { method: "POST", body: form, headers: token ? { Authorization: `Bearer ${token}` } : {} })
  if (!res.ok) {
    let msg = `Erreur ${res.status}`
    try { const b = await res.json(); if (typeof b.detail === "string") msg = b.detail } catch {}
    throw new ApiError(res.status, msg)
  }
  return (await res.json()).id as number
}

export default function DocumentsPage() {
  const { can } = useAuth()
  const list = useApi<{ items: Att[] }>(`${P}/attachments`)
  const entries = useApi<{ items: Entry[] }>(`${P}/entries?size=100`)
  const [entry, setEntry] = React.useState("")
  const [file, setFile] = React.useState<File | null>(null)
  const [note, setNote] = React.useState("")
  const [busy, setBusy] = React.useState(false)
  async function attach() {
    if (!file || !entry) return
    setBusy(true)
    try {
      const media_id = await uploadMedia(file)
      await call("/attachments", "POST", { media_id, entry_id: Number(entry), note: note || null }, "Pièce rattachée")
      setFile(null); setNote(""); list.reload()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }
  return (
    <AccPage title="Pièces justificatives">
      <p className="text-sm text-muted-foreground">Les pièces (factures, relevés, contrats) sont déposées dans le stockage de médias de Pokou, puis rattachées à une écriture. Elles restent lisibles par l&apos;équipe qui a accès à la comptabilité, et par elle seule.</p>
      {can("accounting.entry") && (
        <Card><CardHeader><CardTitle>Rattacher une pièce</CardTitle><CardDescription>PDF, image ou document, rattaché à une écriture (brouillon ou validée : une pièce n&apos;altère pas l&apos;écriture).</CardDescription></CardHeader>
          <CardContent className="flex flex-wrap items-end gap-3">
            <Field label="Écriture"><NativeSelect value={entry} onChange={setEntry} className="w-80"><option value="">Choisir…</option>{entries.data?.items.map((e) => <option key={e.id} value={e.id}>{e.number ?? "Brouillon"} · {e.date} · {e.label}</option>)}</NativeSelect></Field>
            <Field label="Fichier"><Input type="file" className="h-9 w-64" onChange={(e) => setFile(e.target.files?.[0] ?? null)} /></Field>
            <Field label="Note"><Input className="h-9" value={note} onChange={(e) => setNote(e.target.value)} /></Field>
            <Btn disabled={!file || !entry || busy} onClick={attach}>Déposer et rattacher</Btn>
          </CardContent></Card>)}
      <ErrorNote error={list.error} />
      <SimpleTable<Att> rows={list.data?.items ?? null} empty="Aucune pièce rattachée." columns={[
        { header: "Fichier", cell: (a) => <button className="underline" onClick={() => openMedia(a.media_id).catch((e) => toast.error((e as Error).message))}>{a.filename ?? `Média ${a.media_id}`}</button> },
        { header: "Rattachée à", cell: (a) => (a.entry_id ? `Écriture n° ${a.entry_id}` : `Facture n° ${a.invoice_id}`) }, { header: "Note", cell: (a) => a.note ?? "" },
        { header: "Par", cell: (a) => a.created_by ?? "—" }, { header: "Le", cell: (a) => when(a.created_at) },
        { header: "", cell: (a) => can("accounting.entry") ? <Button size="sm" variant="ghost" onClick={async () => { try { await call(`/attachments/${a.id}`, "DELETE", undefined, "Pièce détachée"); list.reload() } catch { /* toast */ } }}>Détacher</Button> : null }]} />
    </AccPage>
  )
}
