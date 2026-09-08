+++
title = "Evidence Tracker"
description = "Master checklist to track evidence collection status across all Module A and Module B controls for the Kubernetes on Microsoft Azure Advanced Specialization (V2.5.1)."
weight = 80
toc = true
+++

The Excel version mirrors the table below with status dropdowns and one row per control.

{{% alert type="tip" title="Download the workfiles" %}}
{{< download href="templates/audit/evidence-tracker.xlsx" label="evidence-tracker.xlsx" >}}<br>
{{< download href="templates/audit/pre-qual-checklist.xlsx" label="pre-qual-checklist.xlsx" >}}
{{% /alert %}}

{{% alert type="tip" %}}
  Copy this tracker into your project management tool (Excel, Azure DevOps, Jira, or SharePoint)
  and assign owners and due dates for each control. Update status as evidence is collected.
{{% /alert %}}

## Status legend

| Symbol | Meaning |
|---|---|
| ⬜ | Not started |
| 🟡 | In progress |
| ✅ | Complete – evidence ready |
| ❌ | Blocked / gap identified |
| ⚠️ | Submitted – awaiting auditor confirmation |

---

## Pre-Qualification Gate

| Item | Owner | Status | Notes |
|---|---|---|---|
| Active Solutions Partner designation confirmed | | ⬜ | Digital & App Innovation OR Data & AI |
| ≥2 FTE with CKA / CKAD / OpenShift cert (B.1.1) | | ⬜ | |
| ≥3 unique Kubernetes-on-Azure customers (12 months) | | ⬜ | For Module B controls |
| ≥2 unique cloud-foundation customers (12 months) | | ⬜ | For Module A controls (or waiver) |
| Module A waiver evidence (optional) | | ⬜ | A+B Pass within 2 years OR AEMSP Module 3.A |
| Audit requested via Partner Center | | ⬜ | |

---

## Module A – Azure Essentials Cloud Foundation

| Control | Description | Owner | Due Date | Status | Notes |
|---|---|---|---|---|---|
| A.1.1 | Cloud & AI Adoption Business Strategy | | | ⬜ | FinOps Review + CASE |
| A.1.2 | Cloud & AI Adoption Plan | | | ⬜ | Cost mgmt + DevOps Capability Assessment |
| A.2.1 | Security & Governance Tooling | | | ⬜ | Defender + Cloud Adoption Security Review |
| A.2.2 | Well-Architected Workloads | | | ⬜ | WAR before deployment |
| A.3.1 | Repeatable Deployment (ALZ) | | | ⬜ | Identity + Network + Resource Org; Azure Landing Zone Review |
| A.3.2 | Plan for Skilling | | | ⬜ | IT Admin / Governance / Ops / Security roles |
| A.3.3 | Operations Management Tooling | | | ⬜ | Monitor / Automation / Backup + sanitized security artifact |

---

## Module B – Kubernetes on Microsoft Azure

| Control | Description | Owner | Due Date | Status | Notes |
|---|---|---|---|---|---|
| B.1.1 | Certification (CKA / CKAD / OpenShift) | | | ⬜ | ≥2 FTE |
| B.2.1 | Workload Assessment | | | ⬜ | Dependency mapping + remediation; 2 artifacts each |
| B.3.1 | Solution Design | | | ⬜ | Full AKS design areas; 2 artifacts each |
| B.3.2 | Azure Well-Architected Review of Workloads | | | ⬜ | 3 workloads, 2 pillars each |
| B.4.1 | Delivery | | | ⬜ | AKS or ARO; ≥2 of SOW / design / project plan / arch / as-built |
| B.5.1 | Service Validation and Testing | | | ⬜ | **Customer sign-off required** |
| B.5.2 | Post-deployment Documentation | | | ⬜ | CI/CD + post-deploy ops |

---

## Certification holders mapping (B.1.1)

| # | Full name | Role / Title | Cert | Issued by | Issue date | Expiry | Verification link |
|---|---|---|---|---|---|---|---|
| 1 | | | CKA | Linux Foundation | | | |
| 2 | | | CKAD | Linux Foundation | | | |
| 3 | | | RH OpenShift Admin | Red Hat | | | |
| 4 | | | RH OpenShift Developer | Red Hat | | | |

> Add rows as needed. **2 FTE minimum**, each holding at least one of the above.

---

## Reference customer matrix

| # | Customer (anon) | Module A used? | Module B used? | Engagement type | Completion date | Sign-off (B.5.1) |
|---|---|---|---|---|---|---|
| A | Customer A | ✅ | ✅ | AKS baseline – greenfield | | ⬜ |
| B | Customer B | ✅ | ✅ | AKS secure baseline – regulated | | ⬜ |
| C | Customer C | ⬜ | ✅ | AKS multi-region migration | | ⬜ |

---

## Evidence submission log

| Date | Control | Document name | Version | Submitted to | Confirmation received |
|---|---|---|---|---|---|
| | | | | | |

---

## Auditor queries & responses

| Date received | Control | Query | Response | Date resolved |
|---|---|---|---|---|
| | | | | |

