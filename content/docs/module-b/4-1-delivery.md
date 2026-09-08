+++
title = "B.4.1 – Delivery"
linkTitle = "4.1 Delivery"
description = "Evidence requirements for control B.4.1 – delivering AKS or Azure Red Hat OpenShift projects for three unique customers."
weight = 50
toc = true
modules = ["Module B"]
+++

## What the Auditor Checks

The partner must provide evidence of their ability to implement customer **application modernisation or migration** projects to Azure, from one of the following Azure scenarios:

- **Azure Kubernetes Service (AKS)**
- **Azure Red Hat OpenShift (ARO)**

**Typical questions:**

- Which scenario(s) did you deliver against?
- Can you show the project start → production deployment artifacts?
- Where is the as-built documentation?

---

## Required Evidence Checklist

Evidence for **3 unique customers** with Kubernetes projects completed in the last **12 months**. **At least 2 of the following per customer**:

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | **Signed Statements of Work (SOWs)** for the projects | PDF | ⬜ |
| 2 | **Solution design documents** for all projects | PDF, Word | ⬜ |
| 3 | **Project plan** and migration / deployment sequence | Project, PDF, Excel | ⬜ |
| 4 | **Architecture diagrams** | PDF, Visio, draw.io | ⬜ |
| 5 | **As-built documentation** | PDF, Word | ⬜ |

{{% alert type="tip" %}}
  The same artifact created for B.3.1 (design documents, architecture diagrams) will
  usually satisfy two of the five line items here. Add the SOW + as-built as the
  delivery-side proof points.
{{% /alert %}}

---

## Evidence Guidance

### SOW

The SOW should clearly identify:

- The Azure scenario (AKS or ARO)
- Scope (cluster baseline, GitOps, workload migration, hypercare)
- Deliverables
- Acceptance criteria
- Customer signature + date

Anonymise customer / commercial detail before submitting.

### Project plan & deployment sequence

Show the **sequencing**, not just the tasks:

1. Landing zone deployment
2. Cluster baseline + GitOps repo bootstrap
3. Platform team training + cutover rehearsal
4. First workload migration / deployment
5. Pilot in production
6. Subsequent workloads
7. Hypercare exit criteria

### Architecture diagrams

Include at least:

- Logical diagram (services, namespaces, ingress, egress, identity)
- Physical diagram (VNets, subnets, AZs, regions)
- Sequence / data-flow diagram for the primary workload

### As-built documentation

Once production cuts over, the as-built should freeze:

- Cluster name, version, region, AZ topology, node pools
- Add-ons enabled (Defender, Azure Monitor, Workload Identity, Open Service Mesh / Istio)
- Network topology with VNet IDs, subnet CIDRs, Private DNS zones
- Secrets / identity bindings
- Backup configuration
- Observability dashboards + alerts

---

## Evidence Status

| Customer | Artifacts (≥2) | Owner | Due Date | Status | Notes |
|---|---|---|---|---|---|
| Customer A | | | | ⬜ | |
| Customer B | | | | ⬜ | |
| Customer C | | | | ⬜ | |

---

## Common Gaps

| Gap | Remediation |
|---|---|
| SOW unsigned or in draft | Get a signed counterpart — even retrospectively if the project is complete |
| As-built was never produced | Generate from the running cluster (`kubectl`, ARM export, `terraform show`) and have the customer technical lead sign |
| Only 1 customer has all artifacts | Sample 2 artifacts per customer rather than chase all 5 |

