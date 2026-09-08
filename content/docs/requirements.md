+++
title = "Pre-Qualification Requirements"
description = "Requirements your organisation must meet before applying for the Kubernetes on Microsoft Azure Advanced Specialization (V2.5.1) audit."
weight = 20
toc = true
+++

{{% alert type="warning" %}}
  All requirement categories below must be satisfied **before** requesting an audit.
  Review each section carefully and confirm readiness with your Microsoft Partner
  Development Manager (PDM).
{{% /alert %}}

## Requirement 1 – Active Solutions Partner Designation

Your organisation must hold an **active** Solutions Partner designation in **at least one** of the following:

| Designation | How to verify |
|---|---|
| Solutions Partner for **Digital & App Innovation (Azure)** | Partner Center → Overview → Membership |
| Solutions Partner for **Data & AI (Azure)** | Partner Center → Overview → Membership |

> ✅ **Evidence needed:** Screenshot of active designation from Partner Center, or the Partner Center PDF report showing designation status.

---

## Requirement 2 – Kubernetes Certifications (Module B, control B.1.1)

The partner must have **at least two (2) full-time employees** who hold **at least one** of the following certifications:

| Certification | Issued by | Renewal |
|---|---|---|
| **Certified Kubernetes Administrator (CKA)** | Linux Foundation / CNCF | 2-year validity |
| **Certified Kubernetes Application Developer (CKAD)** | Linux Foundation / CNCF | 2-year validity |
| **Red Hat OpenShift Administrator** | Red Hat | Per Red Hat policy |
| **Red Hat OpenShift Developer** | Red Hat | Per Red Hat policy |

{{% alert type="tip" %}}
  Add **Certified Kubernetes Security Specialist (CKS)** to your bench if you target the
  AKS secure baseline or regulated workloads — it isn't required by V2.5.1 but it makes
  Module B controls B.3.1 (Solution Design) and B.3.2 (Well-Architected Review) much easier
  to evidence.
{{% /alert %}}

> ✅ **Evidence needed:**
> - Verified certification from Linux Foundation / Red Hat (transcript URL or PDF)
> - Evidence that each certified person is a **current full-time employee** (HR letter, contract summary, payslip stub)

---

## Requirement 3 – Reference Customers

Unless stated otherwise, the partner must show **at least three (3) unique customers** with Kubernetes on Azure deployments completed in the **last twelve (12) months**.

Module A controls require **two (2) unique customers** (may overlap with the Module B customers).

> ✅ **Evidence needed:** Customer names, project dates, deployment scope summary. Anonymisation as "Customer A / B / C" is acceptable in the evidence package.

{{% alert type="note" %}}
  The same customer can be used across multiple controls, and a single case study can be
  referenced repeatedly. The auditor cares about depth of evidence per control, not breadth
  of unique customers per control.
{{% /alert %}}

---

## Requirement 4 – Module A Waiver (if applicable)

The partner can **waive Module A** by providing evidence of one of:

- A recent (within **2 years**) Pass result for any Azure specialization Module A+B audit, **OR**
- A Pass result for **Azure Expert MSP (AEMSP) V1.9+ Module 3.A** within the last year

{{% alert type="warning" %}}
  Partners who sequentially waive Module A in multiple A+B audits and then waive out of
  AEMSP Module 3.A within a two-year timeline will likely be required to take a Module A
  audit at A+B renewal. Contact `azureAS@microsoft.com` if unsure.
{{% /alert %}}

---

## Requirement 5 – Third-Party Remote Audit

The audit is conducted by **Information Security Systems International, LLC (ISSI)**, a Microsoft-approved third-party.

1. Confirm pre-qualification (Requirements 1–4 above are met)
2. Request audit via **Partner Center → Benefits → Advanced Specializations**
3. Receive auditor assignment and kickoff call scheduling (audit must be conducted within **30 calendar days** of approval for audit)
4. Submit evidence package to the auditor
5. Complete the audit session (4 hours for Module B only, 8 hours for Module A + B combined)
6. Address Gap Review findings (if required) within **15 calendar days**
7. Receive Final Report (Pass / No Pass) within **5 business days** of completion

> ✅ **Evidence needed:** This entire repository constitutes your evidence preparation package. Use [Module A](/docs/module-a/1-1-cloud-ai-adoption-business-strategy) and [Module B](/docs/module-b/1-1-certification) pages for control-level evidence.

---

## Quick Readiness Checklist

| # | Requirement | Status |
|---|---|---|
| 1 | Active Solutions Partner designation (Digital & App Innovation OR Data & AI) | ⬜ |
| 2 | ≥2 FTE hold CKA / CKAD / RH OpenShift Dev or Admin (B.1.1) | ⬜ |
| 3 | ≥3 unique Kubernetes-on-Azure customers in last 12 months (B-controls) | ⬜ |
| 4 | ≥2 unique cloud-foundation customers in last 12 months (A-controls) | ⬜ |
| 5 | Module A waiver evidence (optional, if applicable) | ⬜ |
| 6 | Audit requested and evidence package prepared | ⬜ |

A Pass result is valid for **2 years**.

