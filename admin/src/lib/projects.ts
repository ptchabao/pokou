// Libellés et types partagés du module Projets.
export type Opt = [string, string]

export const STATUS: Opt[] = [
  ["idea", "Idée"], ["study", "Étude"], ["framing", "Cadrage"], ["planned", "Planifié"],
  ["running", "En cours"], ["suspended", "Suspendu"], ["closed", "Clôturé"], ["abandoned", "Abandonné"],
]
export const PRIORITY: Opt[] = [["low", "Basse"], ["normal", "Normale"], ["high", "Haute"], ["critical", "Critique"]]
export const WBS_KIND: Opt[] = [
  ["program", "Programme"], ["phase", "Phase"], ["package", "Lot"], ["activity", "Activité"], ["task", "Tâche"], ["subtask", "Sous-tâche"],
]
export const TASK_STATUS: Opt[] = [["todo", "À faire"], ["in_progress", "En cours"], ["done", "Terminé"], ["blocked", "Bloqué"]]
export const RES_KIND: Opt[] = [["person", "Personnel"], ["equipment", "Équipement"], ["material", "Matériel"], ["vehicle", "Véhicule"]]
export const BUDGET_KIND: Opt[] = [
  ["estimate", "Estimation"], ["initial", "Budget initial"], ["financing", "Financement"],
  ["commitment", "Engagement"], ["expense", "Dépense"], ["forecast", "Prévision"],
]
export const STAKE_KIND: Opt[] = [
  ["client", "Client"], ["partner", "Partenaire"], ["funder", "Bailleur"], ["supplier", "Fournisseur"],
  ["beneficiary", "Bénéficiaire"], ["authority", "Autorité"], ["other", "Autre"],
]
export const PURCHASE_STATUS: Opt[] = [
  ["request", "Demande"], ["consultation", "Consultation"], ["quote", "Devis reçu"], ["ordered", "Commandé"],
  ["received", "Réceptionné"], ["cancelled", "Annulé"],
]
export const DOC_TYPE: Opt[] = [
  ["contract", "Contrat"], ["plan", "Plan"], ["report", "Rapport"], ["quote", "Devis"], ["invoice", "Facture"],
  ["proof", "Pièce justificative"], ["minutes", "Compte rendu"], ["other", "Autre"],
]
export const MEETING_STATUS: Opt[] = [["planned", "Prévue"], ["held", "Tenue"], ["cancelled", "Annulée"]]
export const ITEM_KIND: Opt[] = [["decision", "Décision"], ["action", "Action de suivi"]]
export const ITEM_STATUS: Opt[] = [["open", "Ouverte"], ["done", "Faite"], ["cancelled", "Annulée"]]
export const RISK_STATUS: Opt[] = [["open", "Ouvert"], ["mitigated", "Atténué"], ["occurred", "Survenu"], ["closed", "Clos"]]
export const IND_KIND: Opt[] = [
  ["performance", "Performance"], ["cost", "Coût"], ["schedule", "Délai"], ["quality", "Qualité"], ["impact", "Impact"],
]
export const QUALITY_KIND: Opt[] = [
  ["criterion", "Critère"], ["control", "Contrôle"], ["nonconformity", "Non-conformité"], ["corrective", "Action corrective"],
]
export const QUALITY_STATUS: Opt[] = [["open", "Ouvert"], ["in_progress", "En cours"], ["done", "Fait"], ["cancelled", "Annulé"]]
export const QUALITY_RESULT: Opt[] = [["pass", "Conforme"], ["fail", "Non conforme"], ["pending", "À contrôler"]]
export const SEVERITY: Opt[] = [["minor", "Mineure"], ["major", "Majeure"], ["critical", "Critique"]]
export const CHANGE_STATUS: Opt[] = [
  ["draft", "Brouillon"], ["submitted", "Soumise"], ["approved", "Approuvée"], ["rejected", "Refusée"], ["implemented", "Mise en œuvre"],
]
export const DELIV_STATUS: Opt[] = [
  ["expected", "Attendu"], ["delivered", "Livré"], ["validated", "Validé"], ["received", "Réceptionné"], ["rejected", "Rejeté"],
]
export const MILESTONE_STATUS: Opt[] = [["planned", "Prévu"], ["reached", "Atteint"], ["missed", "Manqué"]]

export const label = (opts: Opt[], v: string | null | undefined) => opts.find(([k]) => k === v)?.[1] ?? v ?? "—"

export type Project = {
  id: number; code: string; name: string; description: string | null; portfolio: string | null; program: string | null
  category: string | null; priority: string; status: string; start_date: string | null; end_date: string | null
  manager_id: number | null; manager_id_name?: string; budget_amount: number | null; currency: string
  need: string | null; opportunity: string | null; feasibility: string | null; relevance_score: number | null
  objectives: string | null; scope: string | null; expected_results: string | null; beneficiaries: string | null
  constraints: string | null; progress: number
  counts?: Record<string, number>; allowed_transitions?: string[]
}

export const day = (iso?: string | null) =>
  iso ? new Intl.DateTimeFormat("fr-FR", { dateStyle: "medium" }).format(new Date(iso.slice(0, 10) + "T00:00:00")) : "—"

export const money = (n: number | null | undefined, cur = "XOF") =>
  n == null ? "—" : `${new Intl.NumberFormat("fr-FR").format(n)} ${cur === "XOF" ? "FCFA" : cur}`

/** Niveau d'un risque d'après sa criticité (probabilité × impact, 1 à 25). */
export function riskLevel(score: number): { label: string; tone: "danger" | "gold" | "info" | "success" } {
  if (score >= 15) return { label: "Critique", tone: "danger" }
  if (score >= 10) return { label: "Élevé", tone: "gold" }
  if (score >= 5) return { label: "Modéré", tone: "info" }
  return { label: "Faible", tone: "success" }
}

export const PROJECT_MENU: { group: string; items: { title: string; url: string }[] }[] = [
  { group: "Portefeuille", items: [
    { title: "Portefeuille de projets", url: "/projets/" },
    { title: "Identification et étude", url: "/projets/identification/" },
    { title: "Cadrage et définition", url: "/projets/cadrage/" },
    { title: "Structuration (WBS)", url: "/projets/wbs/" },
  ] },
  { group: "Planification et organisation", items: [
    { title: "Planification et calendrier", url: "/projets/planification/" },
    { title: "Ressources", url: "/projets/ressources/" },
    { title: "Budget et finances", url: "/projets/budget/" },
    { title: "Parties prenantes", url: "/projets/parties-prenantes/" },
  ] },
  { group: "Exécution et coordination", items: [
    { title: "Tâches et activités", url: "/projets/taches/" },
    { title: "Équipes et collaboration", url: "/projets/equipes/" },
    { title: "Achats et approvisionnements", url: "/projets/achats/" },
    { title: "Documents", url: "/projets/documents/" },
    { title: "Réunions et décisions", url: "/projets/reunions/" },
  ] },
  { group: "Contrôle et maîtrise", items: [
    { title: "Risques", url: "/projets/risques/" },
    { title: "Suivi et contrôle", url: "/projets/suivi/" },
    { title: "Qualité", url: "/projets/qualite/" },
    { title: "Changements et validations", url: "/projets/changements/" },
  ] },
  { group: "Résultats et clôture", items: [
    { title: "Livrables et résultats", url: "/projets/livrables/" },
    { title: "Évaluation et impact", url: "/projets/evaluation/" },
    { title: "Clôture et capitalisation", url: "/projets/cloture/" },
  ] },
]
