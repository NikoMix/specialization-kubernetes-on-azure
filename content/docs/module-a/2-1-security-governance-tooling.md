+++
title = "A.2.1 – Security & Governance Tooling"
linkTitle = "2.1 Security & Governance Tooling"
description = "Evidence requirements for control A.2.1 – security baseline via Defender for Cloud and Cloud Adoption Security Review for two unique customers."
weight = 30
toc = true
modules = ["Module A"]
+++

## What the Auditor Checks

The partner must demonstrate the ability to deploy required **governance tools for compliance and security** for **2 unique customer projects** completed in the last 12 months.

**Typical questions:**

- Where do you start the security baseline — Defender for Cloud or a 3P CNAPP?
- How do you map findings to Azure Policy initiatives?
- How does the Cloud Adoption Security Review feed into the design?

---

## Required Evidence Checklist

Evidence for **2 unique customers** (last 12 months).

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | **Microsoft Defender for Cloud baseline** export (or 3P CNAPP equivalent) | PDF, JSON, Screenshot pack | ⬜ |
| 2 | **Cloud Adoption Security Review** assessment output | PDF, Excel | ⬜ |
| 3 | Governance tooling demonstration (Azure Policy initiative, custom policies, exemption process) | PDF, Bicep / Terraform repo link | ⬜ |
| 4 | Per-customer summary showing how findings were remediated | PDF, Word | ⬜ |

{{% alert type="tip" %}}
  For AKS, the Defender for Cloud baseline must explicitly include **Defender for
  Containers** posture and runtime findings — these are central to Module B and the
  auditor will look for continuity between A.2.1 and B.3.1.
{{% /alert %}}

---

## Evidence Guidance

### Defender for Cloud baseline

Capture the **Secure Score** at engagement start and after remediation. Include:

- Defender plans enabled per subscription (Defender for Containers, Servers, Storage, Key Vault, ...)
- Top 10 recommendations addressed
- Policy initiative assigned at the management-group or subscription scope
- Continuous export configuration (Log Analytics / Event Hub)

### Cloud Adoption Security Review

Run the [Cloud Adoption Security Review](https://learn.microsoft.com/en-us/assessments/) and export the output. Map each finding to an Azure Policy or a customer-facing remediation backlog item.

### Governance tooling

Show your repeatable governance baseline — Azure Policy initiative (custom or built-in), custom policies for AKS (e.g. require Workload Identity, deny `latest` tag, require image source registry), and exemption process.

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
| Defender plans enabled but Secure Score not exported | Export at two points in time (start + after remediation) and compare |
| Cloud Adoption Security Review skipped | Run it — it is the named assessment for V2.5.1 |
| 3P CNAPP used with no Azure-native equivalent | Acceptable, but include a one-page mapping showing parity with Defender for Cloud capabilities |

