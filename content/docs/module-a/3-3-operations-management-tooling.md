+++
title = "A.3.3 – Operations Management Tooling"
linkTitle = "3.3 Operations Management Tooling"
description = "Evidence requirements for control A.3.3 – operations management tooling, automated security and compliance checks, and sanitized audit-ready artifacts."
weight = 70
toc = true
modules = ["Module A"]
+++

## What the Auditor Checks

The partner must demonstrate the use of Azure products (or equivalent) to help their customer or managed service provider **operate the environment** after deployment, and must show **automated security & compliance checks** with **at least one sanitized artifact** as evidence.

**Typical questions:**

- Which operations tool is in production for the customer?
- Where are the automated security & compliance checks running?
- Can you show one sanitized artifact from a real pipeline run?

---

## Required Evidence Checklist

Evidence for **2 unique customers** with projects completed in the last **12 months**.

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | At least one of: **Azure Monitor**, **Azure Automation**, **Azure Backup / Site Recovery** documented deployment (or 3P equivalent) | PDF, Bicep / Terraform repo link | ⬜ |
| 2 | **Automated security & compliance checks** via GitHub Actions / Azure DevOps / 3P integrated with Microsoft Security DevOps | YAML pipeline file | ⬜ |
| 3 | **One sanitized artifact** from the checks (see options below) | PDF, JSON, YAML | ⬜ |
| 4 | **Azure Advisor Reliability Review** export | PDF, Excel | ⬜ |

### Sanitized artifact — accepted options (pick any one)

- Security scan report (e.g. from static analysis or secret scanning)
- Monitoring dashboard export (e.g. from Azure Monitor or Log Analytics)
- Audit-ready YAML pipeline file showing integrated security tasks + code-scanning logs (e.g. CodeQL or push protection)
- Software Bill of Materials (SBOM)
- Snapshot of policy-as-code compliance (e.g. Azure Policy results)

{{% alert type="warning" %}}
  All artifacts must be **free of PII and customer IP**, **timestamped**, and **traceable
  to specific pipeline runs**. Strip customer names, internal hostnames, and any
  identifiers before submitting.
{{% /alert %}}

---

## Evidence Guidance

### Operations management tooling

For AKS engagements, the documented deployment will typically include:

- **Azure Monitor** with **Container Insights** + **Managed Prometheus** + **Managed Grafana**
- **Log Analytics workspace** for cluster logs and audit logs
- **Action Groups** wired to email / Teams / PagerDuty / ServiceNow
- **Backup for AKS** (or Velero) for cluster-state and persistent-volume backup

### Automated security & compliance checks

The pipeline must demonstrate **automated** (not manual) checks. Typical AKS examples:

- **GitHub Advanced Security** with code scanning (CodeQL), secret scanning, push protection
- **Microsoft Defender for DevOps** integration in Azure DevOps / GitHub
- **Trivy** or **Microsoft Defender for Containers** image scan in CI
- **OPA / Conftest** or **Azure Policy `what-if`** in CI for K8s manifests
- **Notation / Notary v2** image signing step

### Sanitized artifact tips

- For YAML pipeline files, strip repo / customer paths and replace with `<CUSTOMER>` placeholders
- For dashboard exports, blur or remove subscription IDs, resource names, and metric values that could re-identify a customer
- For Azure Policy snapshots, keep the policy IDs and remediation tasks; redact resource IDs

### Azure Advisor Reliability Review

Export from [Azure Advisor](https://portal.azure.com/#view/Microsoft_Azure_Expert/AdvisorMenuBlade/~/overview) → Reliability tab. V2.5.1 explicitly references **Azure Advisor Reliability Reviews** (the previous "Resiliency Reviews" naming has been retired).

---

## Evidence Status

| Customer | Artifact chosen | Owner | Due Date | Status | Notes |
|---|---|---|---|---|---|
| Customer A | | | | ⬜ | |
| Customer B | | | | ⬜ | |

---

## Common Gaps

| Gap | Remediation |
|---|---|
| Monitoring set up but no formal deployment doc | Write a 2-page Ops Management deployment note linked to the IaC repo |
| Security checks are manual or run only ad-hoc | Move them into a recurring CI pipeline with a scheduled trigger |
| Artifact still contains customer IDs | Re-sanitise; replace identifiers with placeholders |
| No Azure Advisor Reliability Review export | Export from portal; one click |

