"use client"

import { ComingSoon } from "@/components/accounting/acc"

export default function Page() {
  return (
    <ComingSoon title="Emprunts et financements"
      intro="Le suivi des emprunts n'est pas encore ouvert. Aucun tableau d'amortissement n'est calculé tant que la fonction n'existe pas."
      items={["Fiche d'emprunt (établissement, capital, taux, durée) liée au compte 162", "Tableau d'amortissement du prêt (annuités constantes ou capital constant)",
        "Écritures automatiques des échéances (capital, intérêts 671) et suivi du capital restant dû", "Échéancier des financements et des lignes de crédit"]} />
  )
}
