# Course Grocery et Win Pokou — point de jonction avec Honam Livraison (28C)

Le chantier 28E (Djembé, Grocery) ajoute la course Grocery **de façon autonome**,
sans toucher au flux des courses Honam Pharmacie. Le chantier 28C (Honam
Livraison) généralise les types de courses ; à la fusion, la course Grocery
doit rejoindre ce mécanisme générique.

## Ce que 28E réutilise tel quel

- `CourierProfile` (statut, essai, adhésion, pack, moyen de transport, position,
  disponibilité) et `honam_rules.courier_can_accept`, `rides_left`,
  `reward_referrer`, `new_delivery_code`, `distance_km`, `DELIVERY_TIERS`.
- Le registre `honam_courier_ledger` : une course Grocery livrée écrit une ligne
  `kind="RIDE"`, `rides=-1` (ou `-2` au-delà de 10 km, D5), avec la nouvelle
  colonne `grocery_order_id` (migration `0068_djembe_grocery`).

## Ce que 28E ajoute à part (à fondre)

| 28E (autonome) | À rejoindre dans 28C |
| --- | --- |
| `GET /grocery/courier/rides` (disponibles + miennes) | le flux unique des courses du coursier (`/honam/courier/rides` généralisé) avec un champ `type = "GROCERY"` |
| `POST /grocery/courier/rides/{id}/accept · decline · pickup · deliver · fail` | les actions génériques de course |
| `GroceryOrder.courier_id`, `accepted_at`, `picked_up_at`, `delivered_at`, `delivery_code`, `code_attempts`, `vehicle`, `ride_credits` | la table/les colonnes génériques de course de 28C |
| `honam_courier_ledger.grocery_order_id` | la référence de course générique du registre (type + identifiant) |
| `GroceryOrder.courier_payout_status` (DUE → PAID, versé depuis la console) | le versement de la course au code par le prestataire, commun à Honam Livraison et Grocery (D5) |
| Côté appli : `GroceryCourierRidesScreen` (carte « Courses Grocery » dans l'écran coursier) | la liste unifiée des courses de l'écran coursier |

## Règles propres à Grocery à garder à la fusion

- Véhicule : plus de 10 kg → moto avec coffre ou voiture (`MOTO_BOX`) ; plus de
  25 kg → voiture seulement (`CAR`) — `grocery_rules.courier_fits`.
- Supplément de panier lourd (D5) : +500 / +1 000 FCFA au Togo, +750 / +1 500 FCFA
  en Côte d'Ivoire ; il revient entier au coursier avec la course.
- Au-delà de 10 km : course au double de la première tranche, 2 crédits.
- Livraison ratée : client remboursé en entier, aucun crédit décompté.
