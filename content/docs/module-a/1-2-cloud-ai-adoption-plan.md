+++
title = "A.1.2 – Cloud & AI Adoption Plan"
linkTitle = "1.2 Cloud & AI Adoption Plan"
description = "Evidence requirements for control A.1.2 – planning and tracking cloud and AI adoption projects with cost management and DevOps capability outputs."
weight = 20
toc = true
modules = ["Module A"]
+++

## What the Auditor Checks

The partner must have a strategy for **planning and tracking** the completion of cloud & AI adoption projects, with priorities tied to analytics, app modernisation, or AI adoption.

**Typical questions:**

- How do you produce a per-customer Azure cost forecast before deployment?
- Which DevOps capability gaps are you closing in the customer team?
- Where do you track progress against the plan?

---

## Required Evidence Checklist

Evidence for **2 unique customers** with projects completed in the last **12 months**. At least **2 of the documents below per customer**:

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | **Cost management report with Azure pricing calculator output** (REQUIRED) | PDF, Excel | ⬜ |
| 2 | **DevOps Capability Assessment report** (REQUIRED) | PDF, Excel | ⬜ |
| 3 | Plan / project tracker showing strategic inputs and completion | PDF, Excel, Project file | ⬜ |

{{% alert type="tip" %}}
  The two REQUIRED documents above are the minimum acceptable. Add the plan / tracker if
  you want to demonstrate maturity beyond the minimum.
{{% /alert %}}

---

## Evidence Guidance

### Cost management report

Export from **Azure Cost Management + Billing** showing:

- 3-month historical actuals
- Forward forecast for the planned deployment scope
- Pricing calculator screenshots / export for the proposed AKS / AKS+ACA / hybrid topology

For AKS specifically, the cost report should at minimum cover:

- System node pool + user node pool(s) by SKU and count
- Container Registry SKU
- Load Balancer / App Gateway / Front Door
- Log Analytics workspace ingestion estimate
- Networking (VNet peering, ExpressRoute / VPN, NAT)
- Defender for Containers per-vCore cost

### DevOps Capability Assessment

Output from the DevOps Capability Assessment (or a comparable partner tool — e.g. an internal DORA scoring sheet). Should cover:

- Source control practices
- CI / CD maturity (build, test, deploy)
- IaC adoption
- Observability practices
- Security / supply-chain practices

Use the gaps to feed the **Plan for Skilling** (A.3.2) deliverable.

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
| Pricing calculator output is missing | Re-run the calculator for the deployed topology; export PDF |
| DevOps assessment is just bullet points in an HLD | Run a formal assessment with the customer DevOps lead present |
| Forecast doesn't include Defender / Backup / observability cost | Add these line items — they are commonly underestimated for AKS |

