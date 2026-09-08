+++
title = "B.3.2 – Azure Well-Architected Review of Workloads"
linkTitle = "3.2 Azure Well-Architected Review"
description = "Evidence requirements for control B.3.2 – Azure Well-Architected Review export for three Kubernetes workloads with two pillars each."
weight = 40
toc = true
modules = ["Module B"]
+++

## What the Auditor Checks

The partner must demonstrate the usage of an **Azure Well-Architected Review** on container-based workloads or applications in Azure.

The review can be conducted **before, during, or after deployment** (unlike A.2.2 where pre-deployment is required).

**Typical questions:**

- Which pillars did you export, and why those two?
- Which recommendations made it into the customer's backlog?
- How did the review change the design?

---

## Required Evidence Checklist

Evidence for **3 workloads or applications** running in Kubernetes on Azure, completed in the last **12 months**. **2 pillars exported per customer**.

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | **Well-Architected Review export** indicating customer name (anonymised acceptable) | PDF, Excel | ⬜ |
| 2 | Pillar selection rationale per customer | PDF, Word | ⬜ |

{{% alert type="tip" %}}
  For AKS workloads we recommend the pillar pair **Reliability + Security** for baseline /
  regulated engagements, or **Reliability + Operational Excellence** for GitOps-heavy
  engagements. Performance Efficiency + Cost Optimization are valid secondary pillars but
  rarely the most informative for AKS first-prod reviews.
{{% /alert %}}

---

## Evidence Guidance

### Running the WAR

Use the [Azure Well-Architected Review](https://learn.microsoft.com/assessments/azure-architecture-review/). For AKS, walk through:

- **Reliability** — multi-AZ node pools, multi-region, PDBs, surge upgrade, planned maintenance, Backup for AKS, DR drill cadence
- **Operational Excellence** — GitOps (Flux v2 or Argo CD), IaC, observability, runbook coverage, on-call rota
- **Security** — Workload Identity, Defender for Containers, Azure Policy for AKS, image signing + SBOM, runtime threat detection, secrets in Key Vault
- **Performance Efficiency** — node SKU fit, HPA / KEDA / Karpenter, CNI choice
- **Cost Optimization** — Karpenter consolidation, Spot node pools, reserved instances / savings plans, scale-to-zero with KEDA

### Export & evidence

Export the assessment report as PDF. Per workload, capture:

- Pillar scores
- Top 3 recommendations per pillar
- Backlog item / ticket ID for each recommendation
- Owner + due date for remediation

---

## Evidence Status

| Customer | Workload | Pillars | Owner | Due Date | Status | Notes |
|---|---|---|---|---|---|---|
| Customer A | | | | | ⬜ | |
| Customer B | | | | | ⬜ | |
| Customer C | | | | | ⬜ | |

---

## Common Gaps

| Gap | Remediation |
|---|---|
| Only 1 pillar exported per customer | Re-run for the second pillar; takes ~1 hour with the customer architect |
| WAR scores shown but recommendations not actioned | Show the backlog or ticket links — auditors want to see the loop close |
| Same workload exported for 3 customers | Use 3 distinct workloads — auditors check uniqueness |

