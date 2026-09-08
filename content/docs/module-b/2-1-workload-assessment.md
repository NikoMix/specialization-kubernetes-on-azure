+++
title = "B.2.1 – Workload Assessment"
linkTitle = "2.1 Workload Assessment"
description = "Evidence requirements for control B.2.1 – consistent workload assessment with dependency mapping and remediation for three unique customers."
weight = 20
toc = true
modules = ["Module B"]
+++

## What the Auditor Checks

The partner must demonstrate how they assess each workload prior to migration to ensure **adequate pre-migration and pre-deployment planning and sizing**.

The assessment must include:

1. **Dependency mapping** showing dependencies upstream from the resources being modernised
2. **Remediation steps** for the migration to the cloud

**Typical questions:**

- Which assessment tools did you use, and what did they surface?
- How did dependency mapping change the design?
- Where are the remediation backlog items tracked?

---

## Required Evidence Checklist

Evidence for **3 unique customers** with Kubernetes on Azure projects completed in the last **12 months**. **2 artifacts per customer** from the list below:

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | Output from **Azure Migrate** | PDF, Excel | ⬜ |
| 2 | Output from **Movere** | PDF, Excel | ⬜ |
| 3 | Output from a third-party tool (e.g. Cloudamize, Lakeside, RISC Networks) | PDF, Excel | ⬜ |
| 4 | **Assessment checklist** | PDF, Excel | ⬜ |
| 5 | **Assessment template** | PDF, Word | ⬜ |
| 6 | **Questionnaire** | PDF, Word | ⬜ |
| 7 | **Project plan** | Project, PDF, Excel | ⬜ |
| 8 | **Dependency map** (architecture diagram of upstream / downstream services) | PDF, Visio, draw.io | ⬜ |

{{% alert type="tip" %}}
  Greenfield-only partners may use the **Well-Architected Review (B.3.2)** as alternative
  evidence for this control. State this explicitly in your evidence package — auditors
  understand the substitution but only when it is called out.
{{% /alert %}}

---

## Evidence Guidance

### Dependency mapping

For a containerisation / AKS migration, the dependency map should cover:

- **Upstream services** the workload calls (APIs, DBs, file shares, identity providers, message brokers, observability)
- **Downstream consumers** of the workload (web clients, partner systems, batch readers)
- **Data flows** (sync vs async, payload size, peak throughput)
- **Network requirements** (private endpoints, ExpressRoute, hybrid DNS)
- **State requirements** (stateless, stateful with PVC, stateful with external DB)
- **Secrets / config requirements** (Key Vault, app settings, certificates)

### Remediation steps

Per workload, capture:

- Refactoring required (e.g. extract config, externalise state, replace embedded secrets)
- Container image strategy (base image, multi-stage build, distroless option)
- CI / CD changes (add image scan, sign, push to ACR)
- Networking changes (private endpoints, ingress, egress firewall rules)
- Cutover plan (sequencing, rollback, customer comms)

### Assessment tooling options

For Kubernetes-specific assessments, useful tools include:

- **Azure Migrate: Discovery and assessment** — VM-level dependency mapping
- **Azure Migrate: App Containerization** — direct path to AKS for ASP.NET / Java web apps
- **kubectl describe / cluster-snapshot** — for existing K8s clusters being migrated
- **Karpenter / KEDA / Goldilocks** — for right-sizing recommendations once the workload is on K8s

---

## Evidence Status

| Customer | Artifact 1 | Artifact 2 | Owner | Due Date | Status | Notes |
|---|---|---|---|---|---|---|
| Customer A | | | | | ⬜ | |
| Customer B | | | | | ⬜ | |
| Customer C | | | | | ⬜ | |

---

## Common Gaps

| Gap | Remediation |
|---|---|
| Dependency map exists but is informal (Miro board, whiteboard photo) | Re-draw in Visio / draw.io and export PDF |
| Remediation steps mixed into the design doc | Extract to a dedicated section / artifact |
| Only 2 customers have assessments | Identify a third candidate; even a smaller engagement counts if completed in the last 12 months |
| Greenfield-only partner forgot to invoke the B.3.2 alternative | State the substitution clearly in the evidence index |

