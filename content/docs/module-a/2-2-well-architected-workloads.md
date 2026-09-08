+++
title = "A.2.2 – Well-Architected Workloads"
linkTitle = "2.2 Well-Architected Workloads"
description = "Evidence requirements for control A.2.2 – designing workloads against Azure Architecture Center references and running the Well-Architected Review before deployment."
weight = 40
toc = true
modules = ["Module A"]
+++

## What the Auditor Checks

The partner is required to design workloads that are **well-architected** and are ready for production, using:

- **Reference architectures** from Azure Architecture Center
- **One assessment**: the **Well-Architected Review**, completed for workloads about to be deployed

**Typical questions:**

- Which Azure Architecture Center reference did you start from for this customer?
- When (in the project) did you run the Well-Architected Review?
- Which pillars surfaced the highest-priority recommendations?

---

## Required Evidence Checklist

Evidence for **2 unique customers** with projects completed in the last **12 months**.

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | **Reference architecture** identified from Azure Architecture Center (link + customer-specific diagram) | PDF, Visio / draw.io | ⬜ |
| 2 | **Well-Architected Review** completed **before deployment** — exported output | PDF, Excel | ⬜ |
| 3 | Per-customer summary mapping WAR findings to backlog items | PDF, Word, Excel | ⬜ |

{{% alert type="warning" %}}
  The Well-Architected Review must be conducted **before deployment**. Reviews run after
  go-live still help the customer but do not satisfy this control.
{{% /alert %}}

---

## Evidence Guidance

### Reference architecture

For AKS / container workloads, common starting points include:

- [AKS baseline reference architecture](https://learn.microsoft.com/azure/architecture/reference-architectures/containers/aks/baseline-aks)
- [AKS baseline for regulated workloads (PCI-DSS 3.2.1)](https://learn.microsoft.com/azure/architecture/reference-architectures/containers/aks-pci/aks-pci-intro)
- [AKS multi-region for mission-critical workloads](https://learn.microsoft.com/azure/architecture/reference-architectures/containers/aks-mission-critical/mission-critical-intro)
- [Azure Container Apps reference architecture](https://learn.microsoft.com/azure/architecture/example-scenario/serverless/microservices-with-container-apps)

Include the customer-specific diagram showing how the reference was adapted.

### Well-Architected Review

Run the [WAR assessment](https://learn.microsoft.com/assessments/azure-architecture-review/) using either the **Standard** or **Go-Live** review. Export the report and capture:

- Scores per pillar
- Top recommendations per pillar
- Plan to address each before go-live

---

## Evidence Status

| Customer | Owner | Due Date | Status | Notes |
|---|---|---|---|---|
| Customer A | | | ⬜ | |
| Customer B | | | ⬜ | |

---

## Common Gaps

| Gap | Remediation |
|---|---|
| Reference architecture not named explicitly | Add the link and version date to the HLD |
| WAR run after deployment | Re-run before the next workload or change request lands |
| WAR export omitted in evidence pack | Always export PDF, not just screenshots |

