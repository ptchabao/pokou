"use client"

import { ComingSoon } from "@/components/accounting/acc"

export default function Page() {
  return (
    <ComingSoon title="Conformité"
      intro="Les exports réglementaires ne sont pas encore ouverts. La déclaration de TVA calculée est disponible dans Fiscalité, et la balance et les états s'exportent en CSV."
      items={["Fichier des écritures comptables au format demandé par l'administration fiscale du pays", "Liasse et états annuels (bilan, compte de résultat, tableau des flux, notes annexes)",
        "Calendrier des obligations déclaratives par pays", "Contrôles de conformité du plan comptable et des pièces"]} />
  )
}
