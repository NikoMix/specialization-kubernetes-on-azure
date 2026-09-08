+++
title = "A.3.1 – Repeatable Deployment (Azure Landing Zone)"
linkTitle = "3.1 Repeatable Deployment (ALZ)"
description = "Evidence requirements for control A.3.1 – Azure Landing Zone design and repeatable deployment via Bicep / Terraform / ARM / ALZ Accelerator for two customers."
weight = 50
toc = true
modules = ["Module A"]
+++

## What the Auditor Checks

The partner must demonstrate adherence to **Azure Landing Zone (ALZ) design areas** through a **repeatable deployment**, applied to **2 unique customers**. The deployment must configure, at minimum:

- **Identity** — Microsoft Entra ID (formerly Azure AD) or equivalent identity management
- **Networking architecture** — Azure network topology, hybrid via ExpressRoute / VPN Gateway where applicable
- **Resource organisation** — tagging and naming standards

The partner must indicate **which of the following approaches** they used (per customer):

1. **Start small and expand** — no governance / ops config at deploy time
2. **Full ALZ conceptual architecture** — standard governance / ops config up front
3. **Alternative approach** — proprietary or hybrid, with justification
4. **Brownfield scenario** — existing landing zone updated to follow ALZ best practices

**Typical questions:**

- Which approach did you use and why?
- Where is the Bicep / Terraform / ARM source repo?
- How did the Azure Landing Zone Review confirm multi-region or multi-zone redundancy?

---

## Required Evidence Checklist

Evidence for **2 unique customers**.

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | Deployment IaC: **Bicep**, **Terraform**, or **ARM** templates (any one) **OR** the **Azure Landing Zone Accelerator** (Bicep / Terraform / Portal option) | Repo link, ZIP, PDF readme | ⬜ |
| 2 | **ALZ design document** covering Identity + Networking + Resource Org | PDF, Word, Markdown export | ⬜ |
| 3 | **Azure Landing Zone Review** assessment output confirming multi-region or multi-zone redundancy policy | PDF, Excel | ⬜ |
| 4 | Statement of the **approach** used (1, 2, 3 or 4 from above) per customer | PDF, Word | ⬜ |
| 5 | If customer deviates from the architecture: documented customer requirements justifying the deviation | PDF, Word | ⬜ |

{{% alert type="tip" %}}
  V2.5.1 explicitly recognises the **Azure Landing Zone Accelerator** (including its
  Bicep, Terraform, and portal options) as an accepted toolset for this control. You do
  not have to choose Bicep *and* Terraform *and* ARM — pick one.
{{% /alert %}}

---

## Evidence Guidance

### IaC source

Provide the partner-owned (or customer-owned) repository containing the deployment templates. For AKS-focused engagements, consider:

- [AKS Construction Helper](https://azure.github.io/AKS-Construction/)
- [AKS landing-zone accelerator (Bicep / Terraform / Portal)](https://learn.microsoft.com/azure/cloud-adoption-framework/scenarios/aks/landing-zone-accelerator)
- Azure Verified Modules (AVM) for AKS

### ALZ design document

Cover at least:

- Management group hierarchy
- Subscription topology (platform vs landing-zone subs)
- Identity (Entra ID, PIM, B2B, managed identities)
- Network topology (hub-spoke vs vWAN, ExpressRoute / VPN, NSGs, Azure Firewall, Private DNS)
- Resource organisation (tags, naming convention, locks)

### Azure Landing Zone Review

Run the [Azure Landing Zone Review assessment](https://learn.microsoft.com/assessments/) and capture the output explicitly confirming **multi-region** or **multi-zone redundancy policy** is configured.

---

## Evidence Status

| Customer | Approach (1/2/3/4) | Owner | Due Date | Status | Notes |
|---|---|---|---|---|---|
| Customer A | | | | ⬜ | |
| Customer B | | | | ⬜ | |

---

## Common Gaps

| Gap | Remediation |
|---|---|
| Manual portal deployment with no IaC | Refactor the customer's deployment to IaC before the audit; or use ALZ Accelerator Portal experience (now accepted) |
| Azure Landing Zone Review skipped | Run it; the multi-region / multi-zone confirmation is the gating evidence |
| Approach not stated explicitly | Add a one-line statement to the design document |
| Deviation not justified | Capture a signed customer requirement memo |

