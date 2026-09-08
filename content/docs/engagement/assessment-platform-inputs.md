+++
title = "Microsoft Assessment Platform Inputs"
linkTitle = "Assessment Platform Inputs"
description = "How to feed Microsoft Assessment Platform tools (MAP for Azure, CAF Containers, AKS landing-zone assessment, Azure Advisor) into the engagement backlog."
weight = 50
toc = true
+++

The workbook tracks each assessment plus a backlog tab — every recommendation becomes a row.

{{% alert type="tip" title="Download the workfile" %}}
{{< download href="templates/engagement/assessment-platform-inputs.xlsx" label="assessment-platform-inputs.xlsx" >}}
{{% /alert %}}

## When to use this

Once [discovery](/docs/engagement/discovery-workshop) is complete, before the build phase starts. The
outputs become evidence for Module A and Module B controls and seed the engagement
backlog.

---

## Inputs

- Customer Azure subscription access (Reader at minimum, Contributor for some assessments)
- Customer business sponsor for FinOps + CASE assessments
- Customer technical sponsor for technical assessments

---

## Assessments to run

| Assessment | Purpose | Feeds control(s) |
|---|---|---|
| **FinOps Review** | Cost visibility + optimisation recommendations | A.1.1 (**required**) |
| **Cloud Adoption Strategy Evaluator (CASE)** | Strategy alignment with business outcomes | A.1.1 |
| **Cloud Adoption Security Review** | Security baseline gaps | A.2.1 |
| **Azure Landing Zone Review** | Confirm Identity + Networking + Resource Org coverage, multi-region / multi-zone redundancy | A.3.1 |
| **Azure Well-Architected Review** | Per-workload review across 5 pillars | A.2.2, B.3.2 |
| **Azure Advisor Reliability Review** | Reliability recommendations for the deployed resources | A.3.3 |
| **DevOps Capability Assessment** | DevOps maturity + skilling gaps | A.1.2, A.3.2 |
| **Azure Migrate: Discovery & assessment** | Workload-level dependency mapping + sizing | B.2.1 |
| **Azure Migrate: App Containerization** | Direct path to AKS for ASP.NET / Java web apps | B.2.1 |

---

## CAF Containers scenario inputs

The [Cloud Adoption Framework — application platform scenarios](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/scenarios/app-platform/) provides:

- **AKS landing-zone accelerator** — accepted toolset for A.3.1
- **Decision tree** for AKS vs ACA vs ARO
- **Reference architecture catalogue** (baseline / secure baseline / multi-region)
- **CAF-aligned policy initiative** that can be applied at management-group scope

Pull these into the [reference-architectures](/docs/engagement/reference-architectures) page and the [HLD](/docs/engagement/deliverables/hld-template).

---

## AKS landing-zone assessment

Although not a standalone Microsoft assessment portal, the **AKS landing-zone assessment** is a checklist-driven review of the cluster's alignment to [AKS — plan your design and operations](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/containers/aks-start-here) and the [AKS landing-zone accelerator](https://github.com/Azure/AKS-Landing-Zone-Accelerator). Validate at minimum:

- Identity — Entra ID integration, Workload Identity, Entra group → namespace RBAC
- Networking — private cluster, ingress, egress through Firewall, Private DNS
- Security — Defender for Containers, Azure Policy initiative, image signing
- Governance — tags, naming, locks
- Operations — Container Insights, Managed Prometheus, Backup for AKS
- Cost — Karpenter / scale, Spot node pool option, savings plan / reservations

Result feeds A.3.1 and B.3.1 evidence.

---

## Mapping assessment output → engagement backlog

Every assessment recommendation should become a backlog item with:

- Title
- Source assessment + section reference
- Owner (partner or customer)
- Effort estimate (S / M / L)
- Target phase (Build / Pilot / Hypercare)
- Linked Module A / B control
- Done definition

Use the [engagement backlog template](/docs/engagement/definition-of-done) and the labels seeded by
the `create-issues.yml` workflow.

---

## Output

- Each assessment exported (PDF / Excel)
- Recommendations consolidated into the engagement backlog
- Backlog items labelled and assigned in GitHub Issues

---

## Reuse & contribute back

When a new Microsoft assessment is released (or an existing one is renamed —
e.g., the Azure Advisor "Resiliency Review" → "Reliability Review" rename in V2.5.1),
update this page and submit a PR.

