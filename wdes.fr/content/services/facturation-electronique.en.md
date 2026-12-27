---
layout: service
title: "Electronic invoicing: Factur-X, SuperPDP and Chorus Pro"
description: "End-to-end electronic invoicing: Factur-X (PDF/A-3 with XML), submission and tracking on SuperPDP, delivery to Chorus Pro, Dolibarr, INSEE/INPI and URSSAF."
slug: "e-invoicing"
translationKey: "service-einvoicing"
date: 2026-12-27
lastmod: 2026-12-27
faq:
  - question: "What is a Factur-X invoice?"
    answer: "It is a PDF/A-3 file that contains both the readable invoice and structured XML data. The dematerialisation platform can therefore read, check and transmit the invoice without any re-keying."
  - question: "What is SuperPDP used for?"
    answer: "SuperPDP is a partner dematerialisation platform: we submit invoices there and track their statuses, events and rejections through to their recipient."
  - question: "Do we have to replace our management software?"
    answer: "No. We connect electronic invoicing to your existing tool, or we install and configure Dolibarr's electronic invoicing module if you already use that software."
  - question: "Do you handle company data too?"
    answer: "Yes: we query the INSEE and INPI APIs (SIREN/SIRET, status, address) and track the URSSAF vigilance certificate of your partners."
---

## In short

Wdes SAS sets up end-to-end electronic invoicing: generating Factur-X invoices, submitting and tracking them on a partner dematerialisation platform (SuperPDP), delivering them to Chorus Pro and checking company data.

## What we handle

- **Factur-X invoices**: PDF/A-3 files with embedded XML, compliant profiles, VAT breakdown, payment references and credit notes.
- **SuperPDP**: invoice submission and tracking of statuses, events and rejections.
- **Chorus Pro**: delivery of invoices to the public platform.
- **Other documents**: proformas, purchase orders and self-billing.
- **Company data**: INSEE and INPI API lookups (SIREN/SIRET, status, address) and URSSAF vigilance certificate tracking.
- **Dolibarr**: help installing and configuring the electronic invoicing module.

## Who it is for

- Software vendors that need to add electronic invoicing to their product.
- Companies that invoice the public sector through Chorus Pro.
- Organisations using Dolibarr that want to enable its electronic invoicing module.
- Marketplaces and platforms that issue invoices on behalf of their sellers.

## How it fits into your tools

We start from your existing software: a business application, an ERP, a management tool or the Dolibarr module. The invoicing flow is connected to your customer and product data, then tested against real cases before going live: simple invoices, credit notes, platform rejections, status changes.

You stay in control of your technical choices: we document the exchanges and hand over how the flow works so your team can take it over.

## How a mission runs

1. **Scoping**: your invoice types, your customers (companies, public sector), your obligations and the tool to adapt.
2. **Setup**: Factur-X generation, SuperPDP and Chorus Pro connections, INSEE/INPI and URSSAF data checks.
3. **Testing**: real invoices, credit notes, rejection cases and status tracking.
4. **Go live**: monitoring of the first submissions and documentation of the flow.

## What you get

- An electronic invoicing flow connected to your tool and tested on real invoices.
- Documentation of the exchanges: formats, fields, statuses and rejection handling.
- Tracking of the company data needed to reference your customers and suppliers.

## Things to watch

A Factur-X flow involves generating the PDF, the XML data and the transmission to the platform. We check all three at every step: a compliant PDF that does not carry the right data, or correct data in a non-compliant PDF, will fail the platform's checks. Rejection cases and credit notes are tested before going live.
