"use client"

import Link from "next/link"

import { useApi } from "@/lib/auth"
import { when } from "@/lib/api"
import { OutcomeBadge, OtpStatusBadge, channelLabel, type OtpDetail } from "@/lib/otp"

/** Encart « Codes de connexion » de la fiche Utilisateur : combien de codes
 *  ce numéro a demandés, le dernier résultat, et le lien vers sa fiche. */
export function OtpUserCard({ phone }: { phone: string }) {
  const otp = useApi<OtpDetail>(`/admin/otp/numbers/${encodeURIComponent(phone)}`)
  const s = otp.data?.phone === phone ? otp.data.summary : null
  return (
    <div className="flex flex-col gap-1">
      <div className="flex items-center justify-between gap-2">
        <span className="font-medium">Codes de connexion</span>
        {otp.data?.phone === phone && <OtpStatusBadge status={otp.data.status} />}
      </div>
      {otp.error ? (
        <span className="text-muted-foreground">{otp.error}</span>
      ) : !otp.data ? (
        <span className="text-muted-foreground">Chargement…</span>
      ) : s ? (
        <>
          <span className="text-muted-foreground">
            {s.requests_24h} en 24 h · {s.requests_7d} en 7 j · {s.requests_total} en 90 j
            {s.wrong_codes > 0 && <> · {s.wrong_codes} code{s.wrong_codes > 1 ? "s" : ""} faux</>}
          </span>
          <span className="flex flex-wrap items-center gap-1 text-muted-foreground">
            Dernière demande {when(s.last_request_at)} · {channelLabel(s.last_channel)} <OutcomeBadge outcome={s.last_outcome} />
          </span>
          {(s.locked || s.rate_limited) && (
            <span className="text-destructive">
              {s.locked ? `Verrouillé jusqu'à ${when(s.locked_until)}` : `Limite atteinte jusqu'à ${when(s.rate_limited_until)}`}
            </span>
          )}
        </>
      ) : (
        <span className="text-muted-foreground">Aucune demande de code depuis la mise en service du journal.</span>
      )}
      <Link href={`/codes/?phone=${encodeURIComponent(phone)}`} className="self-start text-primary hover:underline">
        Voir la fiche des codes
      </Link>
    </div>
  )
}
