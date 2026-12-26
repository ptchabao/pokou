"use client"

import * as React from "react"
import { IconCopy, IconLock, IconPlugConnected } from "@tabler/icons-react"
import { toast } from "sonner"

import { ConsoleShell } from "@/components/console-shell"
import { SimpleTable } from "@/components/simple-table"
import { Badge } from "@/components/ui/badge"
import { Button } from "@/components/ui/button"
import { Card, CardContent, CardDescription, CardFooter, CardHeader, CardTitle } from "@/components/ui/card"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select"
import { StatusBadge } from "@/lib/labels"
import { useApi } from "@/lib/auth"
import { api, fcfa, when } from "@/lib/api"

type Source = "console" | "env" | null
type SecretName = "master_key" | "private_key" | "token"
type Field = { label: string; configured: boolean; last4: string | null; source: Source }
type Config = {
  configured: boolean
  mode: "test" | "live"
  mode_source: Source
  store_name: string
  store_name_source: Source
  fields: Record<SecretName, Field>
  ipn_url: string
  base_url: string
  updated_at: string | null
  updated_by: string | null
}
type TestResult = { ok: boolean; mode: string; message: string }
type Payment = {
  id: number; user_id: number; kind: string; amount: number; currency: string
  provider: string; provider_label: string; status: string; method: string | null
  created_at: string | null; confirmed_at: string | null
}
type Recent = { items: Payment[]; counts: Record<string, number>; labels: Record<string, string>; semoa_pending: number }

const SECRETS: SecretName[] = ["master_key", "private_key", "token"]
/** Même format que celui que l'API exige. */
const KEY_RE = /^[A-Za-z0-9_-]{8,255}$/

function SourceBadge({ source }: { source: Source }) {
  if (source === "console") return <Badge variant="secondary">Console</Badge>
  if (source === "env") return <Badge variant="outline">Variable d&apos;environnement</Badge>
  return <Badge variant="destructive">Non renseigné</Badge>
}

export default function PaymentsPage() {
  const config = useApi<Config>("/admin/payments/paydunya")
  const [filter, setFilter] = React.useState("all")
  const recent = useApi<Recent>(`/admin/payments/recent?limit=100${filter === "all" ? "" : `&provider=${filter}`}`)
  const [secrets, setSecrets] = React.useState<Record<SecretName, string>>({ master_key: "", private_key: "", token: "" })
  const [mode, setMode] = React.useState<"test" | "live">("test")
  const [store, setStore] = React.useState("")
  const [busy, setBusy] = React.useState(false)
  const [test, setTest] = React.useState<TestResult | null>(null)

  React.useEffect(() => {
    if (config.data) {
      setMode(config.data.mode)
      setStore(config.data.store_name)
    }
  }, [config.data])

  const errors: Partial<Record<SecretName, string>> = {}
  for (const k of SECRETS) {
    const v = secrets[k].trim()
    if (v && !KEY_RE.test(v)) errors[k] = "8 caractères au moins : lettres, chiffres, - et _"
  }
  const privateKey = secrets.private_key.trim()
  const modeWarning = privateKey && mode === "live" && privateKey.startsWith("test_")
    ? "Clé privée de test (test_…) en mode live"
    : privateKey && mode === "test" && privateKey.startsWith("live_")
      ? "Clé privée de production (live_…) en mode test"
      : null

  async function save() {
    setBusy(true)
    try {
      const body: Record<string, unknown> = { mode, store_name: store.trim() }
      for (const k of SECRETS) if (secrets[k].trim()) body[k] = secrets[k].trim()
      await api("/admin/payments/paydunya", { method: "PUT", body })
      toast.success("Configuration PayDunya enregistrée : elle s'applique au prochain paiement")
      setSecrets({ master_key: "", private_key: "", token: "" })
      setTest(null)
      config.reload()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  async function clearField(k: SecretName) {
    setBusy(true)
    try {
      await api("/admin/payments/paydunya", { method: "PUT", body: { mode, clear: [k] } })
      toast.success("Valeur de la console effacée : la variable d'environnement reprend la main")
      config.reload()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  async function runTest() {
    setBusy(true)
    setTest(null)
    try {
      setTest(await api<TestResult>("/admin/payments/paydunya/test", { method: "POST" }))
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  async function copyIpn() {
    if (!config.data) return
    try {
      await navigator.clipboard.writeText(config.data.ipn_url)
      toast.success("Adresse de l'IPN copiée")
    } catch { toast.error("Copie impossible : sélectionne l'adresse à la main") }
  }

  const c = config.data
  const dirty = SECRETS.some((k) => secrets[k].trim()) || (c && (mode !== c.mode || store.trim() !== c.store_name))
  return (
    <ConsoleShell title="Paiements" permission="settings.manage">
      <p className="text-sm text-muted-foreground">
        PayDunya encaisse le mobile money (T-Money, Flooz, Orange Money, Wave, MTN…) ; la carte passe par Stripe.
        Les réglages saisis ici passent avant les variables d&apos;environnement et s&apos;appliquent au paiement
        suivant, sans redéploiement. Les clés ne sont jamais réaffichées : seuls leurs 4 derniers caractères.
      </p>
      {config.error && <p className="text-sm text-destructive">{config.error}</p>}
      {!c && !config.error && <p className="text-sm text-muted-foreground">Chargement…</p>}
      {c && (
        <Card>
          <CardHeader>
            <CardTitle className="flex flex-wrap items-center gap-2">
              PayDunya
              {c.configured
                ? <Badge variant="secondary">Configuré</Badge>
                : <Badge variant="destructive">Non configuré : mobile money indisponible</Badge>}
              <Badge variant={c.mode === "live" ? "default" : "outline"}>{c.mode === "live" ? "Live" : "Test (bac à sable)"}</Badge>
            </CardTitle>
            <CardDescription>
              Clés de l&apos;application PayDunya (tableau de bord → Intégrez notre API → Détails de l&apos;application).
              Laisse un champ vide pour garder la valeur actuelle.
              {c.updated_at && <> Modifié le {when(c.updated_at)}{c.updated_by ? ` par ${c.updated_by}` : ""}.</>}
            </CardDescription>
          </CardHeader>
          <CardContent className="grid gap-5">
            {SECRETS.map((k) => {
              const f = c.fields[k]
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
                  {errors[k] && <p className="text-xs text-destructive">{errors[k]}</p>}
                </div>
              )
            })}
            <div className="grid gap-4 sm:grid-cols-2">
              <div className="grid gap-1.5">
                <div className="flex items-center gap-2"><Label>Mode</Label><SourceBadge source={c.mode_source} /></div>
                <Select value={mode} onValueChange={(v) => setMode(v as "test" | "live")}>
                  <SelectTrigger className="w-full"><SelectValue /></SelectTrigger>
                  <SelectContent>
                    <SelectItem value="test">Test : bac à sable, comptes fictifs, aucun débit</SelectItem>
                    <SelectItem value="live">Live : paiements réels</SelectItem>
                  </SelectContent>
                </Select>
                {modeWarning
                  ? <p className="text-xs text-destructive">{modeWarning}</p>
                  : <p className="text-xs text-muted-foreground">Adresse de l&apos;API : <code>{c.base_url}</code></p>}
              </div>
              <div className="grid gap-1.5">
                <div className="flex items-center gap-2"><Label htmlFor="store">Nom de la boutique</Label><SourceBadge source={c.store_name_source} /></div>
                <Input id="store" maxLength={100} value={store} onChange={(e) => setStore(e.target.value)} />
                <p className="text-xs text-muted-foreground">Affiché par PayDunya sur sa page de paiement.</p>
              </div>
            </div>
            {test && (
              <p className={`rounded-md border px-3 py-2 text-sm ${test.ok ? "border-green-600/40 text-green-700 dark:text-green-400" : "border-destructive/40 text-destructive"}`}
                role="status">
                {test.ok ? "Connexion réussie. " : "Connexion refusée. "}{test.message}
              </p>
            )}
          </CardContent>
          <CardFooter className="flex flex-wrap justify-end gap-2">
            <Button variant="outline" disabled={busy || !c.configured || !!dirty} onClick={runTest}
              title={dirty ? "Enregistre d'abord tes changements" : "Crée une facture d'essai non payée puis la relit"}>
              <IconPlugConnected className="size-4" />Tester la connexion
            </Button>
            <Button disabled={busy || !dirty || Object.keys(errors).length > 0 || !!modeWarning} onClick={save}>
              Enregistrer
            </Button>
          </CardFooter>
        </Card>
      )}
      {c && (
        <Card>
          <CardHeader>
            <CardTitle>Notification instantanée (IPN)</CardTitle>
            <CardDescription>
              À déclarer dans l&apos;application PayDunya (« URL de notification instantanée »). Pokou l&apos;envoie aussi
              avec chaque facture. Chaque notification est vérifiée (empreinte de la clé principale) puis relue chez
              PayDunya avant d&apos;accorder quoi que ce soit.
            </CardDescription>
          </CardHeader>
          <CardContent className="flex flex-col gap-2 sm:flex-row sm:items-center">
            <code className="min-w-0 flex-1 break-all rounded bg-muted px-2 py-1.5 text-sm">{c.ipn_url}</code>
            <Button variant="outline" size="sm" onClick={copyIpn}><IconCopy className="size-4" />Copier</Button>
          </CardContent>
        </Card>
      )}
      <Card>
        <CardHeader>
          <CardTitle>Paiements récents</CardTitle>
          <CardDescription>
            Tous fournisseurs, y compris les paiements Semoa historiques (avant le 26 déc. 2026), toujours lisibles.
            {recent.data && recent.data.semoa_pending > 0 && (
              <> {recent.data.semoa_pending} paiement(s) Semoa encore en attente : leur confirmation reste possible
              jusqu&apos;au 25 janv. 2027.</>
            )}
          </CardDescription>
        </CardHeader>
        <CardContent>
          {recent.error && <p className="text-sm text-destructive">{recent.error}</p>}
          <SimpleTable<Payment>
            rows={recent.data?.items ?? null}
            empty="Aucun paiement."
            toolbar={
              <Select value={filter} onValueChange={setFilter}>
                <SelectTrigger className="w-56"><SelectValue /></SelectTrigger>
                <SelectContent>
                  <SelectItem value="all">Tous les fournisseurs</SelectItem>
                  {Object.entries(recent.data?.labels ?? {}).map(([k, label]) => (
                    <SelectItem key={k} value={k}>{label}{recent.data?.counts[k] ? ` (${recent.data.counts[k]})` : ""}</SelectItem>
                  ))}
                </SelectContent>
              </Select>
            }
            columns={[
              { header: "N°", cell: (p) => p.id, sortValue: (p) => p.id },
              { header: "Date", cell: (p) => when(p.created_at), sortValue: (p) => p.created_at },
              { header: "Achat", cell: (p) => p.kind },
              { header: "Montant", className: "text-right", cell: (p) => fcfa(p.amount), sortValue: (p) => p.amount },
              { header: "Fournisseur", cell: (p) => p.provider_label, sortValue: (p) => p.provider_label },
              { header: "État", cell: (p) => <StatusBadge status={p.status} /> },
              { header: "Confirmé", cell: (p) => when(p.confirmed_at) },
            ]}
          />
        </CardContent>
      </Card>
    </ConsoleShell>
  )
}
