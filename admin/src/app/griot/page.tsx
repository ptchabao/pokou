"use client"

import * as React from "react"
import { IconMovie, IconPencil, IconPlus, IconTrash } from "@tabler/icons-react"
import { toast } from "sonner"

import { ConsoleShell } from "@/components/console-shell"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Switch } from "@/components/ui/switch"
import { Textarea } from "@/components/ui/textarea"
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table"
import { useApi, useAuth } from "@/lib/auth"
import { api, getToken } from "@/lib/api"

type Media = { id: number; original_filename: string | null } | null

type Episode = {
  id: number; series_id: number; number: number; title: string; description: string | null
  thumbnail: Media; thumbnail_media_id: number | null; youtube_url: string | null
  video: Media; video_media_id: number | null; duration_seconds: number | null
  is_published: boolean; published_at: string | null
  language: string | null; keywords: string | null; views_count: number
}

type Series = {
  id: number; title: string; description: string | null; category: string | null; thumbnail: Media; thumbnail_media_id: number | null
  position: number; is_published: boolean; episodes: Episode[]
}

type SeriesDraft = {
  id: number | null; title: string; description: string; category: string; thumbnail_media_id: number | null; thumbnail_name: string
  position: string; is_published: boolean
}

type EpisodeDraft = {
  id: number | null; series_id: number; title: string; description: string; youtube_url: string
  thumbnail_media_id: number | null; thumbnail_name: string; video_media_id: number | null; video_name: string
  duration_minutes: string; position: string; is_published: boolean; language: string; keywords: string
}

const API_BASE = (process.env.NEXT_PUBLIC_API_BASE ?? "") + "/api/v1"

const minutes = (s: number | null) => (s ? `${Math.max(1, Math.round(s / 60))} min` : "—")

export default function GriotPage() {
  const { can } = useAuth()
  const list = useApi<{ items: Series[] }>("/admin/griot/series")
  const settings = useApi<{ v2: boolean }>("/admin/griot/settings")
  const [series, setSeries] = React.useState<SeriesDraft | null>(null)
  const [episode, setEpisode] = React.useState<EpisodeDraft | null>(null)
  const [busy, setBusy] = React.useState(false)
  const manage = can("griot.manage")
  const setS = (patch: Partial<SeriesDraft>) => setSeries((d) => (d ? { ...d, ...patch } : d))
  const setE = (patch: Partial<EpisodeDraft>) => setEpisode((d) => (d ? { ...d, ...patch } : d))

  const published = (list.data?.items ?? []).reduce(
    (n, s) => n + (s.is_published ? s.episodes.filter((e) => e.is_published).length : 0), 0)

  async function upload(file: File, type: "IMAGE" | "VIDEO"): Promise<number | null> {
    setBusy(true)
    try {
      const form = new FormData()
      form.append("message_type", type)
      form.append("file", file)
      const response = await fetch(API_BASE + "/media/upload", {
        method: "POST", headers: { Authorization: `Bearer ${getToken() ?? ""}` }, body: form,
      })
      if (!response.ok) throw new Error((await response.json().catch(() => ({}))).detail ?? `Erreur ${response.status}`)
      const media = (await response.json()) as { id: number }
      toast.success(type === "IMAGE" ? "Vignette ajoutée" : "Vidéo ajoutée")
      return media.id
    } catch (e) { toast.error((e as Error).message); return null } finally { setBusy(false) }
  }

  function editSeries(s: Series) {
    setSeries({
      id: s.id, title: s.title, description: s.description ?? "", category: s.category ?? "", thumbnail_media_id: s.thumbnail_media_id,
      thumbnail_name: s.thumbnail?.original_filename ?? (s.thumbnail_media_id ? "Vignette actuelle" : ""),
      position: String(s.position), is_published: s.is_published,
    })
  }

  function newEpisode(s: Series) {
    setEpisode({
      id: null, series_id: s.id, title: "", description: "", youtube_url: "", thumbnail_media_id: null, thumbnail_name: "",
      video_media_id: null, video_name: "", duration_minutes: "", position: String(s.episodes.length + 1), is_published: false,
      language: "", keywords: "",
    })
  }

  function editEpisode(e: Episode) {
    setEpisode({
      id: e.id, series_id: e.series_id, title: e.title, description: e.description ?? "", youtube_url: e.youtube_url ?? "",
      thumbnail_media_id: e.thumbnail_media_id, thumbnail_name: e.thumbnail?.original_filename ?? (e.thumbnail_media_id ? "Vignette actuelle" : ""),
      video_media_id: e.video_media_id, video_name: e.video?.original_filename ?? (e.video_media_id ? "Vidéo actuelle" : ""),
      duration_minutes: e.duration_seconds ? String(Math.round((e.duration_seconds / 60) * 100) / 100) : "",
      position: String(e.number), is_published: e.is_published,
      language: e.language ?? "", keywords: e.keywords ?? "",
    })
  }

  async function toggleV2(v2: boolean) {
    try {
      await api("/admin/griot/settings", { method: "PUT", body: { v2 } })
      toast.success(v2 ? "Griot 2 à 6 activé" : "Retour à Griot 1")
      settings.reload()
    } catch (e) { toast.error((e as Error).message) }
  }

  async function saveSeries() {
    if (!series) return
    setBusy(true)
    const body = {
      title: series.title.trim(), description: series.description, category: series.category,
      thumbnail_media_id: series.thumbnail_media_id,
      position: Number(series.position) || 0, is_published: series.is_published,
    }
    try {
      if (series.id === null) await api("/admin/griot/series", { body })
      else await api(`/admin/griot/series/${series.id}`, { method: "PUT", body })
      toast.success(series.id === null ? "Série créée" : "Série modifiée")
      setSeries(null)
      list.reload()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  async function saveEpisode() {
    if (!episode) return
    setBusy(true)
    const body = {
      title: episode.title.trim(), description: episode.description, youtube_url: episode.youtube_url,
      thumbnail_media_id: episode.thumbnail_media_id, video_media_id: episode.video_media_id,
      duration_seconds: episode.duration_minutes ? Math.round(Number(episode.duration_minutes) * 60) : null,
      position: Number(episode.position) || 1, is_published: episode.is_published,
      language: episode.language, keywords: episode.keywords,
    }
    try {
      if (episode.id === null) await api(`/admin/griot/series/${episode.series_id}/episodes`, { body })
      else await api(`/admin/griot/episodes/${episode.id}`, { method: "PUT", body })
      toast.success(episode.id === null ? "Épisode créé" : "Épisode modifié")
      setEpisode(null)
      list.reload()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  async function removeSeries(s: Series) {
    if (!confirm(`Supprimer la série « ${s.title} » et ses ${s.episodes.length} épisode(s) ?`)) return
    try {
      await api(`/admin/griot/series/${s.id}`, { method: "DELETE" })
      toast.success("Série supprimée")
      list.reload()
    } catch (e) { toast.error((e as Error).message) }
  }

  async function removeEpisode(e: Episode) {
    if (!confirm(`Supprimer l'épisode « ${e.title} » ?`)) return
    try {
      await api(`/admin/griot/episodes/${e.id}`, { method: "DELETE" })
      toast.success("Épisode supprimé")
      list.reload()
    } catch (err) { toast.error((err as Error).message) }
  }

  return (
    <ConsoleShell title="Griot" permission="griot.view"
      actions={manage && (
        <Button size="sm" onClick={() => setSeries({ id: null, title: "", description: "", category: "", thumbnail_media_id: null, thumbnail_name: "", position: "0", is_published: false })}>
          <IconPlus />Nouvelle série
        </Button>
      )}>
      <p className="text-sm text-muted-foreground">
        Les séries Pokou en vidéo, pour tous les âges. Un épisode se lit depuis YouTube (lien) ou depuis une vidéo
        téléversée. La carte ocre de l&apos;accueil montre le dernier épisode publié ; tant qu&apos;aucun épisode n&apos;est
        publié, Griot n&apos;apparaît pas dans l&apos;application. {published} épisode(s) publié(s).
      </p>
      {settings.data && (
        <div className="flex items-center justify-between rounded-lg border p-3">
          <div>
            <div className="text-sm font-medium">Griot 2 à 6 : recherche, reprise, séries, tri et Ma liste</div>
            <div className="text-xs text-muted-foreground">
              Évolution du 28 déc. Éteint, l&apos;application revient à Griot 1 (une liste filtrée par catégorie), tel
              qu&apos;en production avant l&apos;évolution.
            </div>
          </div>
          <Switch checked={settings.data.v2} disabled={!manage} onCheckedChange={toggleV2} aria-label="Griot 2 à 6" />
        </div>
      )}
      {list.error && <p className="text-sm text-destructive">{list.error}</p>}
      {list.data && list.data.items.length === 0 && (
        <p className="rounded-lg border border-dashed p-6 text-center text-sm text-muted-foreground">
          Aucune série. Crée une série (par exemple « Grandes figures »), puis ajoute-lui des épisodes.
        </p>
      )}
      {(list.data?.items ?? []).map((s) => (
        <Card key={s.id}>
          <CardHeader className="flex flex-row items-start justify-between gap-3">
            <div>
              <CardTitle className="flex items-center gap-2">
                <IconMovie className="size-4 text-muted-foreground" />{s.title}
                {s.is_published ? <Badge>Publiée</Badge> : <Badge variant="outline">Brouillon</Badge>}
                {s.category && <Badge variant="secondary">{s.category}</Badge>}
              </CardTitle>
              {s.description && <CardDescription>{s.description}</CardDescription>}
            </div>
            {manage && (
              <div className="flex gap-1">
                <Button size="sm" variant="outline" onClick={() => newEpisode(s)}><IconPlus />Épisode</Button>
                <Button size="icon" variant="ghost" aria-label="Modifier la série" onClick={() => editSeries(s)}><IconPencil /></Button>
                <Button size="icon" variant="ghost" aria-label="Supprimer la série" onClick={() => removeSeries(s)}><IconTrash /></Button>
              </div>
            )}
          </CardHeader>
          <CardContent>
            {s.episodes.length === 0 ? (
              <p className="text-sm text-muted-foreground">Aucun épisode.</p>
            ) : (
              <Table>
                <TableHeader>
                  <TableRow>
                    <TableHead className="w-12">N°</TableHead><TableHead>Titre</TableHead><TableHead>Source</TableHead>
                    <TableHead>Durée</TableHead><TableHead>Langue</TableHead><TableHead>Vues</TableHead>
                    <TableHead>État</TableHead><TableHead />
                  </TableRow>
                </TableHeader>
                <TableBody>
                  {s.episodes.map((e) => (
                    <TableRow key={e.id} className={manage ? "cursor-pointer" : ""} onClick={() => manage && editEpisode(e)}>
                      <TableCell>{e.number}</TableCell>
                      <TableCell className="font-medium">{e.title}</TableCell>
                      <TableCell>{e.youtube_url ? "YouTube" : e.video_media_id ? "Vidéo Pokou" : "—"}</TableCell>
                      <TableCell>{minutes(e.duration_seconds)}</TableCell>
                      <TableCell>{e.language ?? "—"}</TableCell>
                      <TableCell>{e.views_count}</TableCell>
                      <TableCell>{e.is_published ? <Badge>Publié</Badge> : <Badge variant="outline">Brouillon</Badge>}</TableCell>
                      <TableCell className="text-right">
                        {manage && (
                          <Button size="icon" variant="ghost" aria-label="Supprimer l'épisode"
                            onClick={(ev) => { ev.stopPropagation(); removeEpisode(e) }}><IconTrash /></Button>
                        )}
                      </TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            )}
          </CardContent>
        </Card>
      ))}

      <Dialog open={series !== null} onOpenChange={(o) => !o && setSeries(null)}>
        <DialogContent className="max-h-[90vh] overflow-y-auto sm:max-w-lg">
          <DialogHeader>
            <DialogTitle>{series?.id === null ? "Nouvelle série" : "Modifier la série"}</DialogTitle>
            <DialogDescription>Elle devient un filtre de l&apos;écran Griot (« Grandes figures », « Contes »…).</DialogDescription>
          </DialogHeader>
          {series && (
            <div className="grid gap-3">
              <div className="grid gap-2">
                <Label htmlFor="s-title">Titre</Label>
                <Input id="s-title" maxLength={80} value={series.title} onChange={(e) => setS({ title: e.target.value })} />
              </div>
              <div className="grid gap-2">
                <Label htmlFor="s-desc">Description</Label>
                <Textarea id="s-desc" maxLength={400} rows={2} value={series.description} onChange={(e) => setS({ description: e.target.value })} />
              </div>
              <div className="grid gap-2">
                <Label htmlFor="s-cat">Catégorie</Label>
                <Input id="s-cat" maxLength={60} placeholder="Comptines, Découvrez l'application Pokou…" value={series.category}
                  onChange={(e) => setS({ category: e.target.value })} />
                <p className="text-xs text-muted-foreground">Filtre de l&apos;accueil Griot, avec son nombre d&apos;épisodes. Vide : le titre de la série.</p>
              </div>
              <div className="grid gap-2">
                <Label htmlFor="s-thumb">Vignette de la série</Label>
                <Input id="s-thumb" type="file" accept="image/png,image/jpeg,image/webp" disabled={busy}
                  onChange={async (e) => { const f = e.target.files?.[0]; if (!f) return; const id = await upload(f, "IMAGE"); if (id) setS({ thumbnail_media_id: id, thumbnail_name: f.name }) }} />
                {series.thumbnail_media_id && (
                  <div className="flex items-center justify-between text-xs text-muted-foreground">
                    <span>{series.thumbnail_name}</span>
                    <button className="underline" onClick={() => setS({ thumbnail_media_id: null, thumbnail_name: "" })}>Retirer</button>
                  </div>
                )}
              </div>
              <div className="grid gap-2">
                <Label htmlFor="s-pos">Ordre</Label>
                <Input id="s-pos" type="number" min={0} max={999} value={series.position} onChange={(e) => setS({ position: e.target.value })} />
              </div>
              <div className="flex items-center justify-between rounded-lg border p-3">
                <div>
                  <div className="text-sm font-medium">Publiée</div>
                  <div className="text-xs text-muted-foreground">Dépubliée, elle cache tous ses épisodes.</div>
                </div>
                <Switch checked={series.is_published} onCheckedChange={(v) => setS({ is_published: v })} />
              </div>
            </div>
          )}
          <DialogFooter>
            <Button variant="outline" onClick={() => setSeries(null)}>Annuler</Button>
            <Button disabled={busy || !series || series.title.trim().length === 0} onClick={saveSeries}>Enregistrer</Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>

      <Dialog open={episode !== null} onOpenChange={(o) => !o && setEpisode(null)}>
        <DialogContent className="max-h-[90vh] overflow-y-auto sm:max-w-xl">
          <DialogHeader>
            <DialogTitle>{episode?.id === null ? "Nouvel épisode" : "Modifier l'épisode"}</DialogTitle>
            <DialogDescription>Un lien YouTube, ou une vidéo téléversée dans Pokou.</DialogDescription>
          </DialogHeader>
          {episode && (
            <div className="grid gap-3">
              <div className="grid gap-2">
                <Label htmlFor="e-title">Titre</Label>
                <Input id="e-title" maxLength={120} value={episode.title} onChange={(e) => setE({ title: e.target.value })} />
              </div>
              <div className="grid gap-2">
                <Label htmlFor="e-desc">Description</Label>
                <Textarea id="e-desc" maxLength={2000} rows={3} value={episode.description} onChange={(e) => setE({ description: e.target.value })} />
              </div>
              <div className="grid gap-2">
                <Label htmlFor="e-yt">Lien YouTube</Label>
                <Input id="e-yt" placeholder="https://www.youtube.com/watch?v=…" value={episode.youtube_url} onChange={(e) => setE({ youtube_url: e.target.value })} />
              </div>
              <div className="grid gap-2">
                <Label htmlFor="e-video">…ou vidéo téléversée (MP4)</Label>
                <Input id="e-video" type="file" accept="video/mp4,video/quicktime,video/webm" disabled={busy}
                  onChange={async (e) => { const f = e.target.files?.[0]; if (!f) return; const id = await upload(f, "VIDEO"); if (id) setE({ video_media_id: id, video_name: f.name }) }} />
                {episode.video_media_id && (
                  <div className="flex items-center justify-between text-xs text-muted-foreground">
                    <span>{episode.video_name}</span>
                    <button className="underline" onClick={() => setE({ video_media_id: null, video_name: "" })}>Retirer</button>
                  </div>
                )}
              </div>
              <div className="grid gap-2">
                <Label htmlFor="e-thumb">Vignette (paysage conseillé)</Label>
                <Input id="e-thumb" type="file" accept="image/png,image/jpeg,image/webp" disabled={busy}
                  onChange={async (e) => { const f = e.target.files?.[0]; if (!f) return; const id = await upload(f, "IMAGE"); if (id) setE({ thumbnail_media_id: id, thumbnail_name: f.name }) }} />
                {episode.thumbnail_media_id && (
                  <div className="flex items-center justify-between text-xs text-muted-foreground">
                    <span>{episode.thumbnail_name}</span>
                    <button className="underline" onClick={() => setE({ thumbnail_media_id: null, thumbnail_name: "" })}>Retirer</button>
                  </div>
                )}
              </div>
              <div className="grid grid-cols-2 gap-3">
                <div className="grid gap-2">
                  <Label htmlFor="e-dur">Durée (minutes)</Label>
                  <Input id="e-dur" type="number" min={0.1} max={360} step="any" value={episode.duration_minutes} onChange={(e) => setE({ duration_minutes: e.target.value })} />
                </div>
                <div className="grid gap-2">
                  <Label htmlFor="e-pos">Numéro d&apos;ordre</Label>
                  <Input id="e-pos" type="number" min={1} value={episode.position} onChange={(e) => setE({ position: e.target.value })} />
                </div>
              </div>
              <div className="grid grid-cols-2 gap-3">
                <div className="grid gap-2">
                  <Label htmlFor="e-lang">Langue</Label>
                  <Input id="e-lang" maxLength={40} placeholder="Français, Éwé, Mina…" value={episode.language} onChange={(e) => setE({ language: e.target.value })} />
                </div>
                <div className="grid gap-2">
                  <Label htmlFor="e-kw">Mots-clés</Label>
                  <Input id="e-kw" maxLength={300} placeholder="enfants, chanson, histoire" value={episode.keywords} onChange={(e) => setE({ keywords: e.target.value })} />
                </div>
              </div>
              <p className="text-xs text-muted-foreground">La recherche de Griot couvre le titre, la série, la langue et les mots-clés (séparés par des virgules).</p>
              <div className="flex items-center justify-between rounded-lg border p-3">
                <div>
                  <div className="text-sm font-medium">Publié</div>
                  <div className="text-xs text-muted-foreground">Le dernier épisode publié passe sur la carte de l&apos;accueil.</div>
                </div>
                <Switch checked={episode.is_published} onCheckedChange={(v) => setE({ is_published: v })} />
              </div>
            </div>
          )}
          <DialogFooter>
            <Button variant="outline" onClick={() => setEpisode(null)}>Annuler</Button>
            <Button disabled={busy || !episode || episode.title.trim().length === 0} onClick={saveEpisode}>Enregistrer</Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>
    </ConsoleShell>
  )
}
