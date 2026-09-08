+++
title = "Audit Process"
description = "End-to-end walkthrough of the V2.5.1 Kubernetes on Microsoft Azure Advanced Specialization third-party remote audit, conducted by ISSI."
weight = 30
toc = true
+++

## Overview

The audit is conducted remotely by **Information Security Systems International, LLC (ISSI)**, the Microsoft-approved third-party auditor for Azure specializations. The audit takes **4 hours** for Module B alone, or **8 hours** for combined Module A + B, depending on scope.

{{% alert type="tip" %}}
Partners are audited against the checklist **active on the date of the audit** — not the date
they applied. The current V2.5.1 checklist is active **1 January – 30 June 2026**.
{{% /alert %}}

---

## High-level steps

| # | Step | Owner | SLA |
|---|---|---|---|
| 1 | Apply for the specialization via Partner Center | Partner | — |
| 2 | Microsoft sends application to auditor (ISSI) | Microsoft | — |
| 3 | Auditor reviews application and contacts the partner | Auditor | — |
| 4 | Partner accepts engagement; agenda issued | Auditor (with partner) | — |
| 5 | Schedule the audit | Partner | within 30 days of approval |
| 6 | Conduct the audit | Auditor | within 30 calendar days of approval |
| 7 | Provide Gap Report (if applicable) | Auditor | 2 business days |
| 8 | Acknowledge Gap Report & schedule Gap Review Meeting | Partner | 2 business days |
| 9 | Complete Gap Review Meeting | Auditor (with partner) | within 15 calendar days |
| 10 | Issue Final Report; notify Microsoft Pass / No Pass | Auditor | 5 business days |
| 11 | Notify partner of program status | Microsoft | 2 business days |

A **Pass** is valid for **2 years**.

---

## Audit phases in detail

### 1. Pre-qualification confirmation

Confirm all [pre-qualification requirements](/docs/requirements) are met.

- Solutions Partner designation active in Partner Center
- ≥2 FTE with CKA / CKAD / OpenShift cert
- ≥3 unique Kubernetes-on-Azure customers in last 12 months
- ≥2 unique cloud-foundation customers in last 12 months (or Module A waiver evidence)

### 2. Audit request via Partner Center

**Partner Center → Benefits → Advanced Specializations → Kubernetes on Microsoft Azure → Request audit**.

- Microsoft routes the request to ISSI
- ISSI sends an engagement letter and asks the partner to confirm acceptance
- Partner pays the audit fee per the published Payment Terms

### 3. Kickoff call with auditor

The kickoff is typically 30–60 minutes. ISSI will:

- Walk through the agenda for the audit day(s)
- Confirm whether Module A is in scope (waiver eligibility check)
- Agree the evidence submission mechanism
- Confirm which subject-matter experts the partner will bring

{{% alert type="tip" %}}
Optional: book the ISSI **1-hour Audit Process & Controls Overview** session, or the
longer **Audit Readiness Preparation** consulting engagement. These are paid offerings
from ISSI, not Microsoft, and are delivered by a different auditor for objectivity.
{{% /alert %}}

### 4. Evidence collection & submission

Use the [Evidence Tracker](/docs/evidence-tracker) to manage collection across all controls.

{{< tabs >}}
{{% tab title="Module A – Cloud Foundation (2 customers)" %}}
| Control | Key evidence |
|---|---|
| [A.1.1 Cloud & AI Adoption Business Strategy](/docs/module-a/1-1-cloud-ai-adoption-business-strategy) | FinOps Review + CASE report |
| [A.1.2 Cloud & AI Adoption Plan](/docs/module-a/1-2-cloud-ai-adoption-plan) | Cost mgmt + DevOps Capability Assessment |
| [A.2.1 Security & Governance Tooling](/docs/module-a/2-1-security-governance-tooling) | Defender baseline + Cloud Adoption Security Review |
| [A.2.2 Well-Architected Workloads](/docs/module-a/2-2-well-architected-workloads) | Reference architecture + WAR pre-deployment |
| [A.3.1 Repeatable Deployment](/docs/module-a/3-1-repeatable-deployment) | ALZ Bicep/Terraform/ARM/Accelerator + ALZ Review |
| [A.3.2 Plan for Skilling](/docs/module-a/3-2-plan-for-skilling) | Skilling plan + KT resources |
| [A.3.3 Operations Management Tooling](/docs/module-a/3-3-operations-management-tooling) | Azure Monitor + sanitized security artifact |
{{% /tab %}}
{{% tab title="Module B – Kubernetes on Azure (3 customers)" %}}
| Control | Key evidence |
|---|---|
| [B.1.1 Certification](/docs/module-b/1-1-certification) | CKA / CKAD / OpenShift transcripts + FTE proof |
| [B.2.1 Workload Assessment](/docs/module-b/2-1-workload-assessment) | Dependency mapping + remediation; 2 artifacts each |
| [B.3.1 Solution Design](/docs/module-b/3-1-solution-design) | Full AKS design areas; 2 artifacts each |
| [B.3.2 Azure Well-Architected Review](/docs/module-b/3-2-azure-well-architected-review) | WAR export, 2 pillars per customer |
| [B.4.1 Delivery](/docs/module-b/4-1-delivery) | SOW / design / project plan / arch / as-built (≥2) |
| [B.5.1 Service Validation and Testing](/docs/module-b/5-1-service-validation-testing) | Test docs + customer sign-off |
| [B.5.2 Post-deployment Documentation](/docs/module-b/5-2-post-deployment-documentation) | CI/CD + post-deploy ops |
{{% /tab %}}
{{< /tabs >}}

### 5. Audit day(s)

The partner provides access to personnel and live demonstrations. Auditors **probe for more information** to verify processes are mature and repeatable — they look for how a document was created, where it lives, and what source materials produced it.

- **PowerPoint** is accepted for high-level overviews, but the partner must also be ready to show **live source files / dashboards / pipelines / repos**
- Excerpts can communicate the overview, but **source documents must be presented**
- Respond to auditor follow-ups in the audit window — don't promise to send later

### 6. Gap Review (if any controls didn't pass on day 1)

{{% alert type="warning" %}}
If the auditor flags Open Action Items, the partner receives a **Gap Report** within
2 business days, must **acknowledge within 2 business days**, and complete the
**Gap Review Meeting within 15 calendar days**. The meeting is no longer than 1 hour.
{{% /alert %}}

- Begin remediation immediately — don't wait for the meeting
- Bring the missing evidence to the Gap Review with full traceability (file name, version, date, source system)

### 7. Final Report & notification

- **Pass** — Final Report issued; Microsoft notified within 2 business days; Partner Center reflects the specialization within 10–15 business days
- **No Pass** — Status shows "Audit Failed" in Partner Center, then resets to "Not Enrolled" within about a week, allowing the partner to re-apply

---

## Timeline summary

| Phase | Typical duration |
|---|---|
| Application → auditor engagement letter | 5–10 business days |
| Scheduling → audit conducted | within 30 calendar days of approval |
| Audit duration | 4h (Module B) or 8h (A+B) |
| Gap Report issued (if any) | 2 business days after audit |
| Gap Review Meeting completed | within 15 calendar days |
| Final Report issued | 5 business days after audit / Gap Review |
| Partner Center reflects badge | 10–15 business days |
| **Total (well-prepared, no gaps)** | **~4–6 weeks** |
| **Total (with Gap Review)** | **~6–8 weeks** |

---

## Key contacts

| Role | Responsibility |
|---|---|
| **Microsoft PDM** | Pre-qualification confirmation, designation queries |
| **ISSI (auditor)** | Evidence submission, audit scheduling, Final Report |
| **`azureAS@microsoft.com`** | Module A waiver questions, program clarifications |
| **Internal engagement lead** | Evidence collection coordination |
| **AKS practice lead** | Module B technical evidence + SME for audit day |
| **Cloud foundation lead** | Module A evidence + SME for audit day |
