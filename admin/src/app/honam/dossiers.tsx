"use client"

import * as React from "react"
import { toast } from "sonner"
import { SimpleTable } from "@/components/simple-table"
import { Fields, Section, act } from "@/components/service-ui"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Label } from "@/components/ui/label"
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select"
import { Sheet, SheetContent, SheetDescription, SheetHeader, SheetTitle } from "@/components/ui/sheet"
import { Textarea } from "@/components/ui/textarea"
import { useApi, useAuth } from "@/lib/auth"
import { when } from "@/lib/api"
import { openMedia } from "@/lib/download"

/** Revue pièce par pièce des dossiers Honam (coursier et pharmacie) :
 *  chaque pièce est validée, refusée avec un motif de la liste fermée, ou un
 *  document supplémentaire est demandé avec sa raison (HON-59, HON-60). */

type Row = {
  kind: "COURIER" | "PHARMACY"; key: number; title: string | null; phone: string | null; country: string
  status: string; points: number; changed: string[]; due_at: string | null; overdue: boolean; decided_at: string | null
}
type Item = {
  code: string; state: string; requested: boolean; reason_code: string | null; message: string | null
  request_reason: string | null; media_id: number | null; media_back_id: number | null; changed: boolean
  doc_type: string | null; valid_until: string | null; holder_name: string | null; decided_at: string | null
}
type Detail = {
  kind: "COURIER" | "PHARMACY"; key: number; title: string | null; phone: string | null; status: string
  reviewed_at: string | null; due_at: string | null; review_due_at: string | null; message: string | null
  resubmitted: boolean; items: Item[]; reasons: string[]; requestable: string[]
  transport?: string | null; license_number?: string; address?: string
}
type Decision = { decision: "VALIDATE" | "REFUSE"; reason_code: string; message: string }

const SCOPES: Record<string, string> = {
  to_resume: "À reprendre", resubmitted: "Renvoyés", pending: "En attente", history: "Historique",
}
const PIECES: Record<string, string> = {
  SELFIE: "Selfie", ID: "Pièce d'identité", LICENSE: "Permis de conduire",
  AUTHORIZATION: "Autorisation d'ouverture", ORDER_REGISTRATION: "Inscription à l'Ordre",
}
const REASONS: Record<string, string> = {
  ILLEGIBLE: "Illisible", EXPIRED: "Expirée", NAME_MISMATCH: "Nom différent du titulaire du compte Mobile Money",
  INCOMPLETE: "Incomplète", OTHER: "Autre (message obligatoire)",
}
const STATES: Record<string, string> = {
  PENDING: "À examiner", VALIDATED: "Validée", REFUSED: "Refusée", REQUESTED: "Demandée", SUBMITTED: "Renvoyée, à revérifier",
}
const KINDS = { COURIER: "Coursier", PHARMACY: "Pharmacie" } as const

export function DossiersPanel() {
  const { can } = useAuth()
  const manage = can("honam.manage")
  const [scope, setScope] = React.useState("pending")
  const list = useApi<{ items: Row[] }>(`/admin/honam/dossiers?scope=${scope}`)
  const [open, setOpen] = React.useState<{ kind: string; key: number } | null>(null)
  const detail = useApi<Detail>(open ? `/admin/honam/dossiers/${open.kind.toLowerCase()}/${open.key}` : null)
  const d = open && detail.data?.key === open.key && detail.data.kind === open.kind ? detail.data : null

  const [decisions, setDecisions] = React.useState<Record<string, Decision>>({})
  const [request, setRequest] = React.useState<{ code: string; reason: string }>({ code: "", reason: "" })
  const [message, setMessage] = React.useState("")
  const [busy, setBusy] = React.useState(false)

  function openDossier(r: Row) {
    setDecisions({}); setRequest({ code: "", reason: "" }); setMessage("")
    setOpen({ kind: r.kind, key: r.key })
  }

  async function showFile(id: number | null) {
    if (!id) return
    try { await openMedia(id) } catch (e) { toast.error((e as Error).message) }
  }

  const items = d?.items ?? []
  const toExamine = items.filter((i) => i.state === "PENDING" || i.state === "SUBMITTED")
  const picked = Object.entries(decisions)
  const invalid = picked.some(([, x]) => x.decision === "REFUSE" && (!x.reason_code || (x.reason_code === "OTHER" && !x.message.trim())))
    || (request.code !== "" && !request.reason.trim())
  const nothing = picked.length === 0 && request.code === ""

  async function submit() {
    if (!d) return
    setBusy(true)
    try {
      const body = [
        ...picked.map(([code, x]) => ({
          code, decision: x.decision,
          ...(x.decision === "REFUSE" ? { reason_code: x.reason_code, message: x.message.trim() || null } : {}),
        })),
        ...(request.code ? [{ code: request.code, decision: "REQUEST", request_reason: request.reason.trim() }] : []),
      ]
      await act(`/admin/honam/dossiers/${d.kind.toLowerCase()}/${d.key}/review`,
        { body: { items: body, message: message.trim() || null } }, "Revue enregistrée")
      setDecisions({}); setRequest({ code: "", reason: "" }); setMessage("")
      detail.reload(); list.reload()
    } catch { /* déjà signalé */ } finally { setBusy(false) }
  }

  async function approve() {
    if (!d) return
    setBusy(true)
    try {
      if (d.kind === "COURIER") {
        await act(`/admin/honam/couriers/${d.key}/validate`, {}, "Candidature acceptée : essai lancé")
      } else {
        await act(`/admin/honam/pharmacy-applications/${d.key}/review`, { body: { decision: "APPROVE" } }, "Dossier validé : la pharmacie est créée")
      }
      detail.reload(); list.reload()
    } catch { /* déjà signalé */ } finally { setBusy(false) }
  }

  const allValidated = items.length > 0 && items.every((i) => i.state === "VALIDATED")
  const canApprove = manage && d?.status === "PENDING" && allValidated

  return (
    <div className="flex flex-col gap-3">
      <p className="text-sm text-muted-foreground">
        Le support marque chaque pièce : validée, refusée avec un motif, ou document de plus demandé avec sa raison. Le candidat est prévenu,
        reprend seulement ces points ; le dossier reste ouvert 30 jours. Une pièce déjà validée n&apos;est jamais redemandée.
      </p>
      <div className="flex items-center gap-2">
        <Select value={scope} onValueChange={setScope}>
          <SelectTrigger className="w-52"><SelectValue /></SelectTrigger>
          <SelectContent>
            {Object.entries(SCOPES).map(([v, label]) => <SelectItem key={v} value={v}>{label}</SelectItem>)}
          </SelectContent>
        </Select>
      </div>
      {list.error && <p className="text-sm text-destructive">{list.error}</p>}
      <SimpleTable rows={list.data?.items ?? null} onRowClick={openDossier}
        empty="Aucun dossier ici." illustration="honam"
        columns={[
          { header: "Dossier", cell: (r) => (
            <div className="flex flex-col"><span className="font-medium">{r.title ?? "—"}</span>
              <span className="text-xs text-muted-foreground">{r.phone} · {r.country}</span></div>
          ) },
          { header: "Type", cell: (r) => KINDS[r.kind] },
          { header: scope === "to_resume" ? "Échéance (30 j)" : scope === "history" ? "Décidé le" : "Réponse due", cell: (r) => (
            scope === "history" ? when(r.decided_at)
              : <span className={r.overdue ? "text-destructive" : ""}>{when(r.due_at)}</span>
          ) },
          { header: "Points", cell: (r) => r.points || "—" },
          { header: "À revérifier", cell: (r) => r.changed.length
            ? <span className="flex flex-wrap gap-1">{r.changed.map((c) => <Badge key={c}>{PIECES[c] ?? c}</Badge>)}</span> : "—" },
        ]} />

      <Sheet open={open !== null} onOpenChange={(o) => !o && setOpen(null)}>
        <SheetContent className="w-full overflow-y-auto sm:max-w-xl">
          <SheetHeader>
            <SheetTitle>{d?.title ?? "Dossier"}</SheetTitle>
            <SheetDescription>{d ? `${KINDS[d.kind]} · ${d.phone ?? ""}` : ""}</SheetDescription>
          </SheetHeader>
          {d ? (
            <div className="flex flex-col gap-4 px-4 pb-6 text-sm">
              <Fields rows={[
                ["Statut", d.status === "INCOMPLETE" || d.status === "TO_RESUME" ? <Badge>À reprendre</Badge> : d.status],
                ["Vérifié le", when(d.reviewed_at)],
                ["Échéance du dossier", when(d.due_at)],
                ["Nouvelle vérification due", when(d.review_due_at)],
                ...(d.kind === "COURIER" ? [["Moyen de transport", d.transport ?? "—"] as [string, React.ReactNode]]
                  : [["N° d'autorisation", d.license_number ?? "—"] as [string, React.ReactNode]]),
              ]} />
              {d.message && <p className="text-muted-foreground">Message au candidat : « {d.message} »</p>}
              {d.resubmitted && (
                <p className="rounded-md border p-2">Dossier renvoyé : seules les pièces marquées « Renvoyée » ont changé, les autres restent validées.</p>
              )}

              <Section title="Pièces">
                {items.length === 0 && <span className="text-muted-foreground">Aucune pièce envoyée.</span>}
                {items.map((i) => {
                  const dec = decisions[i.code]
                  const decidable = manage && (i.state === "PENDING" || i.state === "SUBMITTED")
                  return (
                    <div key={i.code} className="flex flex-col gap-2 rounded-md border p-3">
                      <div className="flex flex-wrap items-center justify-between gap-2">
                        <span className="font-medium">{PIECES[i.code] ?? i.code}</span>
                        <span className="flex items-center gap-1">
                          {i.changed && <Badge>Changé</Badge>}
                          <Badge variant={i.state === "VALIDATED" ? "secondary" : i.state === "REFUSED" ? "destructive" : "outline"}>{STATES[i.state] ?? i.state}</Badge>
                        </span>
                      </div>
                      {i.reason_code && <span className="text-muted-foreground">Motif : {REASONS[i.reason_code] ?? i.reason_code}{i.message ? ` — « ${i.message} »` : ""}</span>}
                      {i.request_reason && <span className="text-muted-foreground">Demandé : {i.request_reason}</span>}
                      {i.holder_name && <span className="text-muted-foreground">Pharmacien titulaire : {i.holder_name}</span>}
                      {i.valid_until && <span className="text-muted-foreground">Valable jusqu&apos;au {i.valid_until}</span>}
                      <div className="flex flex-wrap gap-3">
                        {i.media_id
                          ? <Button size="sm" variant="link" className="h-auto px-0" onClick={() => showFile(i.media_id)}>Ouvrir la pièce{i.media_back_id ? " (recto)" : ""}</Button>
                          : i.state !== "REQUESTED" && <span className="text-muted-foreground">Fichier supprimé</span>}
                        {i.media_back_id && <Button size="sm" variant="link" className="h-auto px-0" onClick={() => showFile(i.media_back_id)}>Ouvrir le verso</Button>}
                      </div>
                      {decidable && (
                        <div className="flex flex-col gap-2">
                          <div className="flex gap-2">
                            <Button size="sm" variant={dec?.decision === "VALIDATE" ? "default" : "outline"}
                              onClick={() => setDecisions({ ...decisions, [i.code]: { decision: "VALIDATE", reason_code: "", message: "" } })}>Valider</Button>
                            <Button size="sm" variant={dec?.decision === "REFUSE" ? "destructive" : "outline"}
                              onClick={() => setDecisions({ ...decisions, [i.code]: { decision: "REFUSE", reason_code: dec?.reason_code ?? "", message: dec?.message ?? "" } })}>Refuser</Button>
                            {dec && <Button size="sm" variant="ghost" onClick={() => setDecisions(Object.fromEntries(Object.entries(decisions).filter(([c]) => c !== i.code)))}>Annuler</Button>}
                          </div>
                          {dec?.decision === "REFUSE" && (
                            <div className="flex flex-col gap-2">
                              <Select value={dec.reason_code} onValueChange={(v) => setDecisions({ ...decisions, [i.code]: { ...dec, reason_code: v } })}>
                                <SelectTrigger><SelectValue placeholder="Motif (liste fermée)" /></SelectTrigger>
                                <SelectContent>
                                  {d.reasons.map((r) => <SelectItem key={r} value={r}>{REASONS[r] ?? r}</SelectItem>)}
                                </SelectContent>
                              </Select>
                              <Textarea placeholder="Message au candidat (facultatif sauf « autre »)" maxLength={500} value={dec.message}
                                onChange={(e) => setDecisions({ ...decisions, [i.code]: { ...dec, message: e.target.value } })} />
                              <span className="text-xs text-muted-foreground">La pièce refusée est supprimée aussitôt (fichier et référence).</span>
                            </div>
                          )}
                        </div>
                      )}
                    </div>
                  )
                })}
              </Section>

              {manage && d.status === "PENDING" && (
                <Section title="Demander un document de plus">
                  <div className="flex flex-col gap-2">
                    <Select value={request.code || "none"} onValueChange={(v) => setRequest({ ...request, code: v === "none" ? "" : v })}>
                      <SelectTrigger><SelectValue /></SelectTrigger>
                      <SelectContent>
                        <SelectItem value="none">Aucun</SelectItem>
                        {d.requestable.filter((c) => !items.some((i) => i.code === c && i.state === "VALIDATED"))
                          .map((c) => <SelectItem key={c} value={c}>{PIECES[c] ?? c}</SelectItem>)}
                      </SelectContent>
                    </Select>
                    {request.code && (
                      <Textarea placeholder="Pourquoi ce document ? (dit au candidat)" maxLength={255} value={request.reason}
                        onChange={(e) => setRequest({ ...request, reason: e.target.value })} />
                    )}
                  </div>
                </Section>
              )}

              {manage && d.status === "PENDING" && toExamine.length + (request.code ? 1 : 0) > 0 && (
                <div className="flex flex-col gap-2">
                  <Label htmlFor="dossier-message">Message du support (facultatif)</Label>
                  <Textarea id="dossier-message" maxLength={500} value={message} onChange={(e) => setMessage(e.target.value)} />
                  <Button disabled={busy || nothing || invalid} onClick={submit}>Enregistrer la revue</Button>
                  <span className="text-xs text-muted-foreground">
                    Si une pièce est refusée ou un document demandé, le dossier passe « à reprendre » 30 jours et le candidat est prévenu.
                  </span>
                </div>
              )}
              {canApprove && (
                <Button disabled={busy} onClick={approve}>
                  {d.kind === "COURIER" ? "Accepter la candidature" : "Valider le dossier"}
                </Button>
              )}
            </div>
          ) : (
            <p className="px-4 text-sm text-muted-foreground">{detail.error ?? "Chargement…"}</p>
          )}
        </SheetContent>
      </Sheet>
    </div>
  )
}
