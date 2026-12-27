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

type ProviderChoice = "auto" | "paydunya" | "paygate"
type PaygateMethod = "direct" | "redirect"
type PaygateConfig = {
  configured: boolean
  redirect_available: boolean
  auth_token: Field
  payment_link_id: string | null
  payment_link_id_source: Source
  method: PaygateMethod
  method_source: Source
  provider_choice: ProviderChoice
  provider_choice_source: Source
  paydunya_configured: boolean
  callback_url: string
  server_ip: string
  updated_at: string | null
  updated_by: string | null
}
type BalanceResult = {
  ok: boolean; reason?: string | null; message: string; ip: string
  flooz?: number | string | null; tmoney?: number | string | null
}
/** Même formats que ceux que l'API exige. */
const LINK_RE = /^[A-Za-z0-9_-]{4,255}$/

const CHOICE_HELP: Record<ProviderChoice, string> = {
  auto: "Togo (+228) : PayGate s'il est configuré, sinon PayDunya. Autres pays : PayDunya.",
  paydunya: "Tous les payeurs passent par PayDunya.",
  paygate: "Tous les payeurs passent par PayGate (Flooz et T-Money du Togo uniquement).",
}

function balance(v: number | string | null | undefined) {
  const n = Number(v)
  return v === null || v === undefined || Number.isNaN(n) ? "—" : fcfa(n)
}

async function copy(text: string, what: string) {
  try {
    await navigator.clipboard.writeText(text)
    toast.success(`${what} copiée`)
  } catch { toast.error("Copie impossible : sélectionne l'adresse à la main") }
}

function PaygateSection() {
  const config = useApi<PaygateConfig>("/admin/payments/paygate")
  const [token, setToken] = React.useState("")
  const [link, setLink] = React.useState("")
  const [method, setMethod] = React.useState<PaygateMethod>("direct")
  const [choice, setChoice] = React.useState<ProviderChoice>("auto")
  const [busy, setBusy] = React.useState(false)
  const [test, setTest] = React.useState<BalanceResult | null>(null)

  React.useEffect(() => {
    if (config.data) {
      setLink(config.data.payment_link_id ?? "")
      setMethod(config.data.method)
      setChoice(config.data.provider_choice)
    }
  }, [config.data])

  const c = config.data
  const tokenError = token.trim() && !KEY_RE.test(token.trim()) ? "8 caractères au moins : lettres, chiffres, - et _" : null
  const linkError = link.trim() && !LINK_RE.test(link.trim()) ? "Lettres, chiffres, - et _" : null
  const willHaveLink = !!link.trim()
  const willHaveToken = !!token.trim() || !!c?.auth_token.configured
  const methodError = method === "redirect" && !willHaveLink ? "La redirection demande l'identifiant de lien de paiement" : null
  const choiceError = choice === "paygate" && !willHaveToken ? "PayGate imposé sans clé API : le mobile money serait indisponible" : null
  const dirty = !!token.trim() || (c && (link.trim() !== (c.payment_link_id ?? "") || method !== c.method || choice !== c.provider_choice))
  const invalid = !!(tokenError || linkError || methodError || choiceError)

  async function save() {
    setBusy(true)
    try {
      const body: Record<string, unknown> = { method, provider_choice: choice }
      if (token.trim()) body.auth_token = token.trim()
      if (link.trim()) body.payment_link_id = link.trim()
      else if (c?.payment_link_id_source === "console") body.clear = ["payment_link_id"]
      await api("/admin/payments/paygate", { method: "PUT", body })
      toast.success("Configuration PayGate enregistrée : elle s'applique au prochain paiement")
      setToken("")
      setTest(null)
      config.reload()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  async function clearToken() {
    if (!c) return
    setBusy(true)
    try {
      await api("/admin/payments/paygate", {
        method: "PUT", body: { method: c.method, provider_choice: c.provider_choice, clear: ["auth_token"] },
      })
      toast.success("Clé de la console effacée : la variable d'environnement reprend la main")
      config.reload()
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  async function runTest() {
    setBusy(true)
    setTest(null)
    try {
      setTest(await api<BalanceResult>("/admin/payments/paygate/test", { method: "POST" }))
    } catch (e) { toast.error((e as Error).message) } finally { setBusy(false) }
  }

  if (config.error) return <p className="text-sm text-destructive">{config.error}</p>
  if (!c) return null
  return (
    <>
      <Card>
        <CardHeader>
          <CardTitle className="flex flex-wrap items-center gap-2">
            PayGate Global
            {c.configured
              ? <Badge variant="secondary">Configuré</Badge>
              : <Badge variant="outline">Non configuré</Badge>}
            <Badge variant="outline">Togo : Flooz, T-Money</Badge>
          </CardTitle>
          <CardDescription>
            Clé API et identifiant de lien de paiement : profil PayGate (paygateglobal.com, espace marchand).
            Laisse la clé vide pour garder la valeur actuelle.
            {c.updated_at && <> Modifié le {when(c.updated_at)}{c.updated_by ? ` par ${c.updated_by}` : ""}.</>}
          </CardDescription>
        </CardHeader>
        <CardContent className="grid gap-5">
          <div className="grid gap-1.5">
            <div className="flex flex-wrap items-center gap-2">
              <Label>Fournisseur mobile money</Label>
              {c.provider_choice_source
                ? <SourceBadge source={c.provider_choice_source} />
                : <Badge variant="outline">Par défaut</Badge>}
            </div>
            <Select value={choice} onValueChange={(v) => setChoice(v as ProviderChoice)}>
              <SelectTrigger className="w-full"><SelectValue /></SelectTrigger>
              <SelectContent>
                <SelectItem value="auto">Automatique (par défaut)</SelectItem>
                <SelectItem value="paydunya">PayDunya pour tous</SelectItem>
                <SelectItem value="paygate">PayGate pour tous</SelectItem>
              </SelectContent>
            </Select>
            {choiceError
              ? <p className="text-xs text-destructive">{choiceError}</p>
              : <p className="text-xs text-muted-foreground">
                  {CHOICE_HELP[choice]} Sans fournisseur adapté configuré, la page affiche « Paiement mobile money
                  momentanément indisponible », jamais de repli silencieux.
                  {!c.paydunya_configured && " PayDunya n'est pas configuré."}
                </p>}
          </div>
          <div className="grid gap-1.5">
            <div className="flex flex-wrap items-center gap-2">
              <Label htmlFor="paygate_token">{c.auth_token.label}</Label>
              <Badge variant="outline"><IconLock className="size-3" />Secret</Badge>
              <SourceBadge source={c.auth_token.source} />
              {c.auth_token.last4 && <code className="rounded bg-muted px-1.5 py-0.5 text-xs">{c.auth_token.last4}</code>}
              {c.auth_token.source === "console" && (
                <Button size="sm" variant="ghost" className="h-6 px-2 text-xs" disabled={busy}
                  onClick={clearToken}>Revenir à l&apos;environnement</Button>
              )}
            </div>
            <Input id="paygate_token" type="password" autoComplete="off"
              placeholder={c.auth_token.configured ? "Inchangée" : "À renseigner"}
              value={token} onChange={(e) => setToken(e.target.value)} />
            {tokenError && <p className="text-xs text-destructive">{tokenError}</p>}
          </div>
          <div className="grid gap-4 sm:grid-cols-2">
            <div className="grid gap-1.5">
              <div className="flex items-center gap-2">
                <Label htmlFor="paygate_link">Identifiant de lien de paiement</Label>
                {c.payment_link_id_source && <SourceBadge source={c.payment_link_id_source} />}
              </div>
              <Input id="paygate_link" autoComplete="off" placeholder="Facultatif" value={link}
                onChange={(e) => setLink(e.target.value)} />
              {linkError
                ? <p className="text-xs text-destructive">{linkError}</p>
                : <p className="text-xs text-muted-foreground">Public (il figure dans l&apos;adresse de la page PayGate). Ce n&apos;est pas la clé API.</p>}
            </div>
            <div className="grid gap-1.5">
              <div className="flex items-center gap-2"><Label>Méthode</Label>{c.method_source && <SourceBadge source={c.method_source} />}</div>
              <Select value={method} onValueChange={(v) => setMethod(v as PaygateMethod)}>
                <SelectTrigger className="w-full"><SelectValue /></SelectTrigger>
                <SelectContent>
                  <SelectItem value="direct">Directe : validation sur le téléphone</SelectItem>
                  <SelectItem value="redirect">Redirection : page PayGate</SelectItem>
                </SelectContent>
              </Select>
              {methodError
                ? <p className="text-xs text-destructive">{methodError}</p>
                : <p className="text-xs text-muted-foreground">
                    {method === "direct"
                      ? "La page pokou.app demande Flooz ou T-Money et le numéro. Avec l'identifiant de lien, la page PayGate est aussi proposée."
                      : "Le client paie sur la page PayGate. Sans montant dans la relecture, rien n'est accordé : préfère la méthode directe."}
                  </p>}
            </div>
          </div>
          {test && (
            <div className={`rounded-md border px-3 py-2 text-sm ${test.ok ? "border-green-600/40 text-green-700 dark:text-green-400" : "border-destructive/40 text-destructive"}`}
              role="status">
              {test.ok
                ? <>Connexion réussie. Solde Flooz : <strong>{balance(test.flooz)}</strong> · Solde T-Money : <strong>{balance(test.tmoney)}</strong></>
                : <>Connexion refusée. {test.message}</>}
              {!test.ok && test.reason === "ip_not_allowed" && (
                <div className="mt-2 flex flex-wrap items-center gap-2">
                  <code className="rounded bg-muted px-1.5 py-0.5 text-xs text-foreground">{test.ip}</code>
                  <Button size="sm" variant="outline" className="h-7" onClick={() => copy(c.server_ip, "Adresse IP")}>
                    <IconCopy className="size-4" />Copier
                  </Button>
                </div>
              )}
            </div>
          )}
        </CardContent>
        <CardFooter className="flex flex-wrap justify-end gap-2">
          <Button variant="outline" disabled={busy || !c.configured || !!dirty} onClick={runTest}
            title={dirty ? "Enregistre d'abord tes changements" : "Consulte les soldes Flooz et T-Money ; ne crée aucun paiement"}>
            <IconPlugConnected className="size-4" />Tester la connexion
          </Button>
          <Button disabled={busy || !dirty || invalid} onClick={save}>Enregistrer</Button>
        </CardFooter>
      </Card>
      <Card>
        <CardHeader>
          <CardTitle>PayGate : URL de rappel et liste blanche</CardTitle>
          <CardDescription>
            À déclarer dans le profil PayGate. Ses notifications ne sont pas signées : Pokou relit toujours l&apos;état
            chez PayGate et contrôle le montant avant d&apos;accorder quoi que ce soit. L&apos;adresse IP du serveur doit
            figurer dans la liste blanche du profil (obligatoire pour la consultation du solde).
          </CardDescription>
        </CardHeader>
        <CardContent className="grid gap-3">
          <div className="flex flex-col gap-2 sm:flex-row sm:items-center">
            <code className="min-w-0 flex-1 break-all rounded bg-muted px-2 py-1.5 text-sm">{c.callback_url}</code>
            <Button variant="outline" size="sm" onClick={() => copy(c.callback_url, "URL de rappel")}>
              <IconCopy className="size-4" />Copier
            </Button>
          </div>
          <div className="flex flex-col gap-2 sm:flex-row sm:items-center">
            <span className="text-sm text-muted-foreground">IP du serveur</span>
            <code className="min-w-0 flex-1 break-all rounded bg-muted px-2 py-1.5 text-sm">{c.server_ip}</code>
            <Button variant="outline" size="sm" onClick={() => copy(c.server_ip, "Adresse IP")}>
              <IconCopy className="size-4" />Copier
            </Button>
          </div>
        </CardContent>
      </Card>
    </>
  )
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
        PayDunya encaisse le mobile money (T-Money, Flooz, Orange Money, Wave, MTN…), et PayGate Global celui du Togo
        (Flooz, T-Money) selon le fournisseur choisi plus bas ; la carte passe par Stripe.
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
                : <Badge variant="destructive">Non configuré : mobile money indisponible hors PayGate</Badge>}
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
      <PaygateSection />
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
