---
layout: service
title: "Paiements et vérification d'identité (KYC/KYB)"
description: "Intégration MangoPay : prélèvements SEPA, authentification forte (SCA), portefeuilles, encaissements et reversements, KYC/KYB, relevés et exports comptables."
slug: "paiements-kyc"
translationKey: "service-payments"
date: 2026-12-27
lastmod: 2026-12-27
faq:
  - question: "Qu'est-ce que le KYC et le KYB ?"
    answer: "Le KYC (Know Your Customer) vérifie l'identité des particuliers ; le KYB (Know Your Business) vérifie celle des sociétés. Nous intégrons le parcours de vérification, le contrôle des documents, le suivi des dates d'expiration et les relances."
  - question: "Comment les fonds des utilisateurs sont-ils isolés ?"
    answer: "Les fonds sont logés dans des portefeuilles dédiés (wallets) chez MangoPay, séparés de la trésorerie de votre plateforme. Nous les relions à vos flux d'encaissement et de reversement."
  - question: "L'authentification forte (SCA) est-elle prise en charge ?"
    answer: "Oui : l'intégration MangoPay couvre les prélèvements SEPA et l'authentification forte (SCA) demandée pour les paiements en ligne."
  - question: "Puis-je récupérer des exports comptables ?"
    answer: "Oui : les frais, les relevés et les exports comptables font partie du suivi des paiements mis en place."
---

## En bref

Wdes SAS intègre les paiements et le contrôle d'identité dans votre plateforme : encaissement des clients, cloisonnement des fonds, reversement aux vendeurs et vérification des particuliers (KYC) comme des sociétés (KYB).

## Ce que nous prenons en charge

- **Prélèvements SEPA** : encaissement des clients par prélèvement.
- **Authentification forte (SCA)** : le parcours d'authentification demandé pour les paiements en ligne.
- **Portefeuilles (wallets)** : portefeuilles dédiés pour isoler les fonds.
- **Mouvements de fonds** : encaissements (payins), reversements (payouts) et virements (bankwire).
- **Suivi financier** : frais, relevés et exports comptables.
- **Vérification d'identité (KYC/KYB)** : documents, parcours hébergé, dates d'expiration et revalidation.

## Pour quels usages ?

- Places de marché qui encaissent pour le compte de vendeurs et leur reversent leurs ventes.
- Plateformes qui doivent vérifier l'identité de leurs utilisateurs avant d'ouvrir un compte.
- Entreprises qui prélèvent leurs clients de façon récurrente par prélèvement SEPA.
- Éditeurs de logiciels qui ajoutent un module de paiement à leur produit.

## Notre approche

1. **Cadrage** : qui paie, qui reçoit, à quel moment, avec quels justificatifs et quels frais.
2. **Intégration** : API MangoPay, portefeuilles, prélèvements SEPA, authentification forte et parcours KYC/KYB.
3. **Contrôles** : frais, relevés, exports comptables et suivi des dates d'expiration des justificatifs.
4. **Suivi** : traitement des rejets, relances des documents expirés et ajustements du parcours.

Vous gardez la maîtrise de vos choix techniques : le code et la documentation du flux restent chez vous, et le prestataire de paiement peut être changé sans repartir de zéro.

## Ce que vous obtenez

- Un parcours d'encaissement et de reversement branché sur votre plateforme et testé sur des cas réels.
- Le suivi des vérifications d'identité : documents demandés, dates d'expiration et relances.
- Des relevés et exports comptables exploitables par votre équipe.

## Déroulé d'une intégration

1. **Ateliers de cadrage** : parcours utilisateur, flux d'argent, responsabilités et justificatifs.
2. **Mise en place technique** : création des portefeuilles, branchement des API MangoPay et des parcours KYC/KYB.
3. **Tests** : encaissements, reversements, prélèvements SEPA, authentification forte et cas de rejet.
4. **Mise en production** : suivi des premiers paiements et documentation du fonctionnement.

## Points d'attention

Les fonds des utilisateurs ne doivent jamais se mélanger à la trésorerie de la plateforme. Nous concevons donc les portefeuilles et les reversements pour que chaque montant encaissé reste traçable, du paiement du client jusqu'au virement du vendeur.
