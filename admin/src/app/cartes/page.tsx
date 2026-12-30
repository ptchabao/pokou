"use client"

import * as React from "react"
import { IconLock, IconPlugConnected } from "@tabler/icons-react"
import { toast } from "sonner"

import { ConsoleShell } from "@/components/console-shell"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Card, CardContent, CardDescription, CardFooter, CardHeader, CardTitle } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Switch } from "@/components/ui/switch"
import { useApi } from "@/lib/auth"
import { api, when } from "@/lib/api"

type Source = "console" | "env" | null
type SecretName = "server_key" | "tiles_key"
type LimitName = "routes_per_day" | "places_per_day" | "routes_per_user" | "places_per_user"
type Field = { label: string; configured: boolean; last4: string | null; source: Source }
type MapsSettings = {
  enabled: boolean
  active: boolean
  tiles_active: boolean
  two_wheeler: boolean
  android_cert: string | null
  android_package: string
  ios_bundle: string
  limits: Record<LimitName, number>
  usage_today: { route: number; place: number }
  fields: Record<SecretName, Field>
  updated_at: string | null
  updated_by: string | null
}
type TestPart = { ok: boolean; message: string }
type TestResult = { ok: boolean; routes: TestPart; tiles: TestPart; enabled: boolean }

const SECRETS: SecretName[] = ["server_key", "tiles_key"]
/** Même format que celui que l'API exige. */
const KEY_RE = /^[A-Za-z0-9_-]{20,128}$/
const CERT_RE = /^([0-9A-Fa-f]{2}:?){19}[0-9A-Fa-f]{2}$/
const LIMITS: { name: LimitName; label: string; help: string }[] = [
  { name: "routes_per_day", label: "Itinéraires par jour (total)", help: "Appels à la Routes API, tous comptes confondus." },
  { name: "routes_per_user", label: "Itinéraires par jour et par compte", help: "Un tracé en cache (moins de 2 min) ne compte pas." },
  { name: "places_per_day", label: "Recherches d'adresse par jour (total)", help: "Autocomplétion et détail d'un lieu (Places API)." },
  { name: "places_per_user", label: "Recherches d'adresse par jour et par compte", help: "Au-delà : la recherche OpenStreetMap reprend." },
]
const SECRET_HELP: Record<SecretName, string> = {
  server_key:
    "Utilisée par le serveur seulement (Routes API, Places API (New), création des sessions de la Map Tiles API). Restreins-la aux adresses IP du serveur et à ces API.",
  tiles_key:
    "Donnée aux applis : la Map Tiles API exige une clé sur chaque tuile, demandée par le téléphone. Restreins-la à la seule Map Tiles API et aux applis Pokou (Android com.pokou.pokou avec l'empreinte ci-dessous, iOS com.pokou.pokou). Sans elle, les cartes gardent les tuiles OpenStreetMap, avec le tracé Google.",
}

function SourceBadge({ source }: { source: Source }) {
  if (source === "console") return <Badge variant="secondary">Console</Badge>
  if (source === "env") return <Badge variant="outline">Variable d&apos;environnement</Badge>
  return <Badge variant="destructive">Non renseignée</Badge>
}

function StatusCard({ s }: { s: MapsSettings }) {
  const [busy, setBusy] = React.useState(false)
  const [test, setTest] = React.useState<TestResult | null>(null)

  async function runTest() {
    setBusy(true)
    setTest(null)
    try {
      setTest(await api<TestResult>("/admin/maps/test", { method: "POST" }))
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  return (
    <Card>
      <CardHeader>
        <CardTitle className="flex flex-wrap items-center gap-2">
          État
          {s.active
            ? <Badge variant="secondary">Itinéraires et adresses : Google</Badge>
            : <Badge variant="outline">Itinéraires : lignes droites · adresses : OpenStreetMap</Badge>}
          {s.tiles_active
            ? <Badge variant="secondary">Fond de carte : Google</Badge>
            : <Badge variant="outline">Fond de carte : OpenStreetMap</Badge>}
          {!s.enabled && <Badge variant="destructive">Google Maps éteint</Badge>}
        </CardTitle>
        <CardDescription>
          Sans clé, ou si Google ne répond pas, les applis gardent automatiquement les cartes actuelles (OpenStreetMap,
          ligne droite) sans qu&apos;aucun écran ne casse. Ce qui part chez Google : les coordonnées des étapes d&apos;une
          course et le texte d&apos;une adresse tapée — jamais un nom ni un numéro.
        </CardDescription>
      </CardHeader>
      <CardContent className="grid gap-4">
        <div className="grid gap-3 sm:grid-cols-2">
          <div>
            <div className="text-xs text-muted-foreground">Itinéraires aujourd&apos;hui</div>
            <div className="font-semibold">
              {s.usage_today.route.toLocaleString("fr-FR")} / {s.limits.routes_per_day.toLocaleString("fr-FR")}
            </div>
          </div>
          <div>
            <div className="text-xs text-muted-foreground">Recherches d&apos;adresse aujourd&apos;hui</div>
            <div className="font-semibold">
              {s.usage_today.place.toLocaleString("fr-FR")} / {s.limits.places_per_day.toLocaleString("fr-FR")}
            </div>
          </div>
        </div>
        <p className="text-xs text-muted-foreground">
          Les tuiles sont demandées par les téléphones, directement à Google : leur nombre se plafonne dans Google
          Cloud (quotas de la Map Tiles API), pas ici.
        </p>
        {test && (
          <div className="grid gap-2" role="status">
            {([["Routes API", test.routes], ["Map Tiles API", test.tiles]] as const).map(([name, part]) => (
              <p key={name} className={`rounded-md border px-3 py-2 text-sm ${part.ok ? "border-green-600/40 text-green-700 dark:text-green-400" : "border-destructive/40 text-destructive"}`}>
                <span className="font-medium">{name} : </span>{part.message}
              </p>
            ))}
          </div>
        )}
      </CardContent>
      <CardFooter className="flex justify-end">
        <Button variant="outline" disabled={busy} onClick={runTest}
          title="Un itinéraire dans Lomé (clé serveur) et une session de tuiles avec son attribution (clé des tuiles)">
          <IconPlugConnected className="size-4" />{busy ? "Test…" : "Tester"}
        </Button>
      </CardFooter>
    </Card>
  )
}

function SettingsCard({ s, onChange }: { s: MapsSettings; onChange: () => void }) {
  const [secrets, setSecrets] = React.useState<Record<SecretName, string>>({ server_key: "", tiles_key: "" })
  const [limits, setLimits] = React.useState<Record<LimitName, string>>(() => ({
    routes_per_day: String(s.limits.routes_per_day), places_per_day: String(s.limits.places_per_day),
    routes_per_user: String(s.limits.routes_per_user), places_per_user: String(s.limits.places_per_user),
  }))
  const [enabled, setEnabled] = React.useState(s.enabled)
  const [twoWheeler, setTwoWheeler] = React.useState(s.two_wheeler)
  const [cert, setCert] = React.useState(s.android_cert ?? "")
  const [busy, setBusy] = React.useState(false)

  const errors: Partial<Record<SecretName | LimitName | "cert", string>> = {}
  for (const k of SECRETS) {
    const v = secrets[k].trim()
    if (v && !KEY_RE.test(v)) errors[k] = "Une clé d'API Google (20 caractères au moins, sans espace)"
  }
  for (const { name } of LIMITS) {
    const n = Number(limits[name])
    if (!/^\d+$/.test(limits[name]) || n > 1_000_000) errors[name] = "Un nombre entre 0 et 1 000 000"
  }
  if (cert.trim() && !CERT_RE.test(cert.trim())) errors.cert = "Empreinte SHA-1 : 20 octets en hexadécimal (AB:CD:…)"

  async function save() {
    setBusy(true)
    try {
      const body: Record<string, unknown> = { enabled, two_wheeler: twoWheeler, android_cert: cert.trim() }
      for (const k of SECRETS) if (secrets[k].trim()) body[k] = secrets[k].trim()
      for (const { name } of LIMITS) body[name] = Number(limits[name])
      await api("/admin/maps/settings", { method: "PUT", body })
      toast.success("Réglages Google Maps enregistrés : ils valent tout de suite dans les applis")
      setSecrets({ server_key: "", tiles_key: "" })
      onChange()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  async function clearField(k: SecretName) {
    setBusy(true)
    try {
      await api("/admin/maps/settings", { method: "PUT", body: { clear: [k] } })
      toast.success("Clé de la console effacée : la variable d'environnement reprend la main")
      onChange()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  return (
    <Card>
      <CardHeader>
        <CardTitle>Réglages</CardTitle>
        <CardDescription>
          Laisse un champ de clé vide pour garder la valeur actuelle ; sans clé ici, la variable GOOGLE_MAPS_API_KEY
          (et GOOGLE_MAPS_TILES_KEY) du serveur sert. Les clés ne sont jamais réaffichées : seuls leurs 4 derniers
          caractères. Le journal d&apos;audit dit quelle clé a changé, jamais sa valeur.
          {s.updated_at && <> Modifié le {when(s.updated_at)}{s.updated_by ? ` par ${s.updated_by}` : ""}.</>}
        </CardDescription>
      </CardHeader>
      <CardContent className="grid gap-6">
        <div className="flex items-start gap-3">
          <Switch id="enabled" checked={enabled} onCheckedChange={setEnabled} />
          <div className="grid gap-0.5">
            <Label htmlFor="enabled">Utiliser Google Maps</Label>
            <p className="text-xs text-muted-foreground">
              Éteint : cartes OpenStreetMap et lignes droites partout, même avec une clé.
            </p>
          </div>
        </div>
        {SECRETS.map((k) => {
          const f = s.fields[k]
          return (
            <div key={k} className="grid gap-1.5">
              <div className="flex flex-wrap items-center gap-2">
                <Label htmlFor={k}>{f.label}</Label>
                <Badge variant="outline"><IconLock className="size-3" />Secret</Badge>
                <SourceBadge source={f.source} />
                {f.last4 && <code className="rounded bg-muted px-1.5 py-0.5 text-xs">{f.last4}</code>}
                {f.source === "console" && (
                  <Button size="sm" variant="ghost" className="h-6 px-2 text-xs" disabled={busy}
                    onClick={() => clearField(k)}>Revenir à l&apos;environnement</Button>
                )}
              </div>
              <Input id={k} type="password" autoComplete="off" placeholder={f.configured ? "Inchangée" : "À renseigner"}
                value={secrets[k]} onChange={(e) => setSecrets({ ...secrets, [k]: e.target.value })} />
              <p className="text-xs text-muted-foreground">{SECRET_HELP[k]}</p>
              {errors[k] && <p className="text-xs text-destructive">{errors[k]}</p>}
            </div>
          )
        })}
        <div className="grid gap-1.5">
          <Label htmlFor="cert">Empreinte SHA-1 du certificat Android (signature Play)</Label>
          <Input id="cert" autoComplete="off" placeholder="AB:CD:EF:…" value={cert} onChange={(e) => setCert(e.target.value)} />
          <p className="text-xs text-muted-foreground">
            Facultatif. Envoyée avec chaque tuile (en-têtes X-Android-Package : {s.android_package} et X-Android-Cert)
            pour une clé des tuiles restreinte aux applis Android. Play Console › Intégrité de l&apos;appli › Signature
            de l&apos;appli. Sur iPhone : X-Ios-Bundle-Identifier : {s.ios_bundle}.
          </p>
          {errors.cert && <p className="text-xs text-destructive">{errors.cert}</p>}
        </div>
        <div className="flex items-start gap-3">
          <Switch id="two_wheeler" checked={twoWheeler} onCheckedChange={setTwoWheeler} />
          <div className="grid gap-0.5">
            <Label htmlFor="two_wheeler">Tracé deux-roues pour les motos</Label>
            <p className="text-xs text-muted-foreground">
              Allumé : mode TWO_WHEELER de la Routes API, facturé au tarif Enterprise (environ 3 fois plus cher).
              Éteint : tracé voiture sans trafic (tarif Essentials). Le bouton « Itinéraire » ouvre de toute façon
              Google Maps en mode deux-roues pour un coursier à moto.
            </p>
          </div>
        </div>
        <div className="grid gap-4 sm:grid-cols-2">
          {LIMITS.map(({ name, label, help }) => (
            <div key={name} className="grid gap-1.5">
              <Label htmlFor={name}>{label}</Label>
              <Input id={name} inputMode="numeric" value={limits[name]}
                onChange={(e) => setLimits({ ...limits, [name]: e.target.value.trim() })} />
              <p className="text-xs text-muted-foreground">{help}</p>
              {errors[name] && <p className="text-xs text-destructive">{errors[name]}</p>}
            </div>
          ))}
        </div>
      </CardContent>
      <CardFooter className="flex justify-end">
        <Button disabled={busy || Object.keys(errors).length > 0} onClick={save}>Enregistrer</Button>
      </CardFooter>
    </Card>
  )
}

export default function GoogleMapsPage() {
  const settings = useApi<MapsSettings>("/admin/maps/settings")
  const s = settings.data
  return (
    <ConsoleShell title="Google Maps" permission="maps.manage">
      <p className="text-sm text-muted-foreground">
        Les cartes des courses Win Pokou (Honam Pharmacie, Honam Livraison, Grocery) et du suivi côté client : fond
        de carte, tracé de la route, distance et durée, et la recherche d&apos;adresse. Le bouton « Itinéraire » des
        coursiers ouvre Google Maps sans clé.
      </p>
      {settings.error && <p className="text-sm text-destructive">{settings.error}</p>}
      {!s && !settings.error && <p className="text-sm text-muted-foreground">Chargement…</p>}
      {s && (
        <>
          <StatusCard s={s} />
          <SettingsCard key={s.updated_at ?? "initial"} s={s} onChange={settings.reload} />
          <Card>
            <CardHeader>
              <CardTitle>Dans Google Cloud</CardTitle>
              <CardDescription>Une seule fois, dans le projet Google Cloud de Pokou (facturation activée).</CardDescription>
            </CardHeader>
            <CardContent>
              <ol className="list-decimal space-y-1 pl-5 text-sm">
                <li>Activer : Routes API, Places API (New), Map Tiles API.</li>
                <li>Clé serveur : restriction d&apos;API (Routes, Places (New), Map Tiles) et restriction d&apos;adresse IP (le serveur de l&apos;API).</li>
                <li>Clé des tuiles : restriction d&apos;API (Map Tiles API seule) et, si possible, restriction aux applis (Android com.pokou.pokou + empreinte SHA-1, iOS com.pokou.pokou).</li>
                <li>Quotas par jour dans « API et services › Quotas » (Map Tiles API surtout) et une alerte de budget.</li>
              </ol>
            </CardContent>
          </Card>
        </>
      )}
    </ConsoleShell>
  )
}
