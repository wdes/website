---
layout: service
title: "Payments and identity verification (KYC/KYB)"
description: "MangoPay integration: SEPA direct debits, strong customer authentication (SCA), wallets, pay-ins and pay-outs, KYC/KYB, statements and accounting exports."
slug: "payments-kyc"
translationKey: "service-payments"
date: 2026-12-27
lastmod: 2026-12-27
faq:
  - question: "What is KYC and KYB?"
    answer: "KYC (Know Your Customer) verifies the identity of individuals; KYB (Know Your Business) verifies that of companies. We integrate the verification flow, document checks, expiry-date tracking and reminders."
  - question: "How are user funds kept separate?"
    answer: "Funds are held in dedicated wallets at MangoPay, separate from your platform's treasury. We connect them to your pay-in and pay-out flows."
  - question: "Is strong customer authentication (SCA) supported?"
    answer: "Yes: the MangoPay integration covers SEPA direct debits and the strong customer authentication (SCA) required for online payments."
  - question: "Can I get accounting exports?"
    answer: "Yes: fees, statements and accounting exports are part of the payment tracking we set up."
---

## In short

Wdes SAS integrates payments and identity checks into your platform: collecting from customers, ring-fencing funds, paying sellers out and verifying individuals (KYC) as well as companies (KYB).

## What we handle

- **SEPA direct debits**: collecting from customers by direct debit.
- **Strong customer authentication (SCA)**: the authentication flow required for online payments.
- **Wallets**: dedicated wallets to keep funds separate.
- **Money movements**: pay-ins, pay-outs and bank wires.
- **Financial tracking**: fees, statements and accounting exports.
- **Identity verification (KYC/KYB)**: documents, hosted flow, expiry dates and revalidation.

## Typical uses

- Marketplaces that collect on behalf of sellers and pay out their sales.
- Platforms that must verify their users' identity before opening an account.
- Companies that collect from their customers recurrently by SEPA direct debit.
- Software vendors adding a payment module to their product.

## Our approach

1. **Scoping**: who pays, who receives, when, with which documents and which fees.
2. **Integration**: MangoPay API, wallets, SEPA direct debits, strong authentication and the KYC/KYB flow.
3. **Checks**: fees, statements, accounting exports and expiry-date tracking for documents.
4. **Follow-up**: handling rejections, reminders for expired documents and flow adjustments.

You stay in control of your technical choices: the code and flow documentation stay with you, and the payment provider can be changed without starting from scratch.

## What you get

- A pay-in and pay-out flow connected to your platform and tested on real cases.
- Tracking of identity verifications: requested documents, expiry dates and reminders.
- Statements and accounting exports your team can work with.

## How an integration runs

1. **Scoping workshops**: user journey, money flows, responsibilities and supporting documents.
2. **Technical setup**: creating wallets, connecting the MangoPay APIs and the KYC/KYB flows.
3. **Testing**: pay-ins, pay-outs, SEPA direct debits, strong authentication and rejection cases.
4. **Go live**: monitoring of the first payments and documentation of how it works.

## Things to watch

User funds must never mix with the platform's own treasury. We therefore design the wallets and pay-outs so that every amount collected stays traceable, from the customer's payment through to the seller's transfer.
