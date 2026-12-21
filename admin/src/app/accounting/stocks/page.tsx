"use client"

import { ComingSoon } from "@/components/accounting/acc"

export default function Page() {
  return (
    <ComingSoon title="Stocks"
      intro="La gestion des stocks n'est pas encore ouverte. Les comptes de classe 3 existent déjà au plan comptable et reçoivent des écritures manuelles."
      items={["Articles, entrepôts et mouvements d'entrée et de sortie", "Valorisation (coût moyen pondéré, premier entré premier sorti)",
        "Inventaire permanent et écritures de variation de stocks (603)", "Dépréciation des stocks (39)"]} />
  )
}
