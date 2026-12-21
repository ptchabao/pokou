"use client"

import { ComingSoon } from "@/components/accounting/acc"

export default function Page() {
  return (
    <ComingSoon title="Assistant comptable"
      intro="L'assistant intelligent n'est pas encore ouvert. Aucune imputation automatique n'est proposée : chaque écriture reste saisie et validée par des personnes."
      items={["Proposition d'imputation (compte, TVA) à partir du libellé d'une facture, toujours soumise à validation humaine",
        "Détection d'anomalies (doublons, montants inhabituels)", "Réponses aux questions sur le plan SYSCOHADA et les écritures du dossier"]} />
  )
}
