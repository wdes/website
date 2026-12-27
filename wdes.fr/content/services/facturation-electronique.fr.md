---
layout: service
title: "Facturation électronique : Factur-X, SuperPDP et Chorus Pro"
description: "Mise en place de la facturation électronique de bout en bout : Factur-X (PDF/A-3 et XML), dépôt et suivi sur SuperPDP, envoi vers Chorus Pro, Dolibarr, INSEE/INPI et URSSAF."
slug: "facturation-electronique"
translationKey: "service-einvoicing"
date: 2026-12-27
lastmod: 2026-12-27
faq:
  - question: "Qu'est-ce qu'une facture Factur-X ?"
    answer: "C'est un fichier PDF/A-3 qui contient à la fois la facture lisible et les données XML structurées. La plateforme de dématérialisation peut ainsi lire, contrôler et transmettre la facture sans ressaisie."
  - question: "À quoi sert SuperPDP ?"
    answer: "SuperPDP est une plateforme de dématérialisation partenaire : nous y déposons les factures et suivons leurs statuts, leurs événements et leurs rejets jusqu'à leur destinataire."
  - question: "Faut-il changer de logiciel de gestion ?"
    answer: "Non. Nous branchons la facturation électronique sur votre outil existant, ou nous installons et configurons le module de facturation électronique de Dolibarr si vous utilisez déjà ce logiciel."
  - question: "Gérez-vous aussi les données des entreprises ?"
    answer: "Oui : nous interrogeons les API INSEE et INPI (SIREN/SIRET, statut, adresse) et nous suivons l'attestation de vigilance URSSAF de vos partenaires."
---

## En bref

Wdes SAS met en place la facturation électronique de bout en bout : génération des factures Factur-X, dépôt et suivi sur une plateforme de dématérialisation partenaire (SuperPDP), envoi vers Chorus Pro et contrôle des données d'entreprises.

## Ce que nous prenons en charge

- **Factures Factur-X** : fichiers PDF/A-3 avec le XML embarqué, profils conformes, ventilation de TVA, références de paiement et avoirs.
- **SuperPDP** : dépôt des factures, suivi des statuts, des événements et des rejets.
- **Chorus Pro** : envoi des factures vers la plateforme publique.
- **Autres documents** : proformas, bons de commande et autofacturation.
- **Données d'entreprises** : interrogation des API INSEE et INPI (SIREN/SIRET, statut, adresse) et suivi de l'attestation de vigilance URSSAF.
- **Dolibarr** : aide à l'installation et à la configuration du module de facturation électronique.

## Pour qui ?

- Éditeurs de logiciels qui doivent intégrer la facturation électronique à leur produit.
- Entreprises qui facturent le secteur public via Chorus Pro.
- Structures qui utilisent Dolibarr et souhaitent activer son module de facturation électronique.
- Marketplaces et plateformes qui émettent des factures pour leurs vendeurs.

## Comment ça s'intègre dans vos outils

Nous partons de votre logiciel existant : application métier, ERP, outil de gestion ou module Dolibarr. Le flux de facturation est branché sur vos données clients et produits, puis testé sur des cas réels avant la mise en production : factures simples, avoirs, rejets de la plateforme, changements de statut.

Vous gardez la maîtrise de vos choix techniques : nous documentons les échanges et vous transmettons le fonctionnement du flux pour que votre équipe puisse le reprendre.

## Déroulé d'une mission

1. **Cadrage** : vos types de factures, vos clients (entreprises, secteur public), vos obligations et l'outil à adapter.
2. **Mise en place** : génération Factur-X, connexion à SuperPDP et à Chorus Pro, contrôle des données INSEE/INPI et URSSAF.
3. **Tests** : factures réelles, avoirs, cas de rejet et suivi des statuts.
4. **Passage en production** : suivi des premiers envois et documentation du flux.

## Ce que vous obtenez

- Un flux de facturation électronique branché sur votre outil et testé sur des factures réelles.
- Une documentation des échanges : formats, champs, statuts et gestion des rejets.
- Le suivi des données d'entreprises nécessaires au référencement de vos clients et fournisseurs.

## Points d'attention

Un flux Factur-X touche à la fois la génération du PDF, les données XML et la transmission à la plateforme. Nous vérifions les trois à chaque étape : un PDF conforme qui ne contient pas les bonnes données, ou des données justes dans un PDF non conforme, ne passent pas le contrôle de la plateforme. Les cas de rejet et les avoirs sont testés avant la mise en production.
