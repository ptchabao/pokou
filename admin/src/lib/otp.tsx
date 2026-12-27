import { Badge } from "@/components/ui/badge"

/** Codes de connexion (journal des demandes de code) : types et libellés
 *  partagés par la page « Codes de connexion » et l'encart de la fiche
 *  Utilisateur. */

export type OtpStatus = "never_registered" | "registered" | "activated" | "active" | "disabled" | "deleted"

export type OtpRow = {
  phone: string
  country: string | null
  user_id: number | null
  full_name: string | null
  status: OtpStatus
  status_label: string
  is_store_review_account: boolean
  requests_24h: number
  requests_7d: number
  requests_total: number
  verified: number
  refused: number
  wrong_codes: number
  last_request_at: string | null
  last_channel: string | null
  last_outcome: string | null
  last_refusal_reason: string | null
  last_send_ok: boolean | null
  locked: boolean
  locked_until: string | null
  rate_limited: boolean
  rate_limited_until: string | null
}

export type JournalBounds = { journal_started_at: string | null; backfilled_since: string | null; retention_days: number }

export type OtpEvent = {
  id: number
  created_at: string
  purpose: string
  requested_channel: string | null
  channel_used: string
  refusal_reason: string | null
  provider_sid: string | null
  ip?: string | null
  user_agent?: string | null
  client_kind?: string | null
  send_ok: boolean | null
  error: string | null
  outcome: string
  wrong_attempts: number
  last_attempt_at: string | null
  verified_at: string | null
  expires_at: string | null
  backfilled: boolean
}

export type OtpLock = {
  locked: boolean
  locked_until: string | null
  rate_limited: boolean
  rate_limited_until: string | null
  recent_failures: number
}

export type OtpDetail = JournalBounds & {
  phone: string
  summary: OtpRow | null
  status: OtpStatus
  status_label: string
  lock: OtpLock
  account: {
    id: number
    full_name: string | null
    created_at: string | null
    last_seen_at: string | null
    terms_accepted_at: string | null
    has_name: boolean
    has_avatar: boolean
    has_birth_date: boolean
    devices: number
    is_active: boolean
    is_store_review_account: boolean
  } | null
  events: OtpEvent[]
}

export const OTP_STATUS_LABELS: Record<OtpStatus, string> = {
  never_registered: "Jamais inscrit",
  registered: "Inscrit, non activé",
  activated: "Activé",
  active: "Actif",
  disabled: "Désactivé",
  deleted: "Supprimé",
}

const STATUS_TONES: Record<OtpStatus, "default" | "secondary" | "destructive" | "outline"> = {
  never_registered: "destructive",
  registered: "default",
  activated: "secondary",
  active: "secondary",
  disabled: "outline",
  deleted: "outline",
}

export function OtpStatusBadge({ status }: { status: OtpStatus }) {
  return <Badge variant={STATUS_TONES[status] ?? "outline"}>{OTP_STATUS_LABELS[status] ?? status}</Badge>
}

export const CHANNEL_LABELS: Record<string, string> = {
  "verify-sms": "Verify · SMS",
  "verify-call": "Verify · appel",
  "verify-whatsapp": "Verify · WhatsApp",
  "pokou-sms": "SMS POKOU",
  "pokou-whatsapp": "WhatsApp (code Pokou)",
  "pokou-sms+whatsapp": "SMS POKOU + WhatsApp",
  demo: "Démonstration (rien n'est envoyé)",
  refused: "Refusée",
  verify: "Verify (avant le journal)",
  pokou: "Code Pokou (avant le journal)",
}

export const REQUESTED_LABELS: Record<string, string> = {
  both: "SMS et WhatsApp", sms: "SMS", whatsapp: "WhatsApp", call: "Appel",
}

export const OUTCOME_LABELS: Record<string, string> = {
  pending: "En attente",
  verified: "Code vérifié",
  wrong_code: "Code faux",
  expired: "Expiré",
  superseded: "Remplacé (autre code accepté)",
  cancelled: "Annulé par le support",
  refused: "Refusée",
}

const OUTCOME_TONES: Record<string, "default" | "secondary" | "destructive" | "outline"> = {
  pending: "default", verified: "secondary", wrong_code: "destructive", expired: "outline",
  superseded: "outline", cancelled: "outline", refused: "destructive",
}

export function OutcomeBadge({ outcome }: { outcome: string | null }) {
  if (!outcome) return <span className="text-muted-foreground">—</span>
  return <Badge variant={OUTCOME_TONES[outcome] ?? "outline"}>{OUTCOME_LABELS[outcome] ?? outcome}</Badge>
}

export const REFUSAL_LABELS: Record<string, string> = {
  web_signup: "Web : numéro sans compte (inscription réservée à l'appli)",
  ip_limit: "Plafond de demandes par adresse IP",
  rate_limit: "Limite de demandes atteinte",
  locked: "Numéro verrouillé (codes faux)",
  resend_too_soon: "Renvoi trop rapproché",
  call_unavailable: "Appel indisponible",
  provider_refused: "Twilio a refusé",
}

export const PURPOSE_LABELS: Record<string, string> = {
  login: "Connexion / inscription",
  phone_change: "Changement de numéro",
  site_login: "Site de paiement",
  courier_wallet: "Wallet coursier",
  unknown: "Inconnu (avant le journal)",
}

export const channelLabel = (c?: string | null) => (c ? CHANNEL_LABELS[c] ?? c : "—")
