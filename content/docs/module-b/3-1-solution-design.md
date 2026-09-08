+++
title = "B.3.1 – Solution Design"
linkTitle = "3.1 Solution Design"
description = "Evidence requirements for control B.3.1 – Kubernetes-specific solution design covering application landscape, performance, DevOps, AKS landing-zone IAM, networking, security, and operations."
weight = 30
toc = true
modules = ["Module B"]
+++

## What the Auditor Checks

The partner must provide **solution designs** showing a consistent approach that addresses the customer requirements from the assessment phase and is **specific to Kubernetes**. The design must cover three primary areas plus a deep set of **AKS landing-zone design areas**.

### Primary areas

- **Application landscape** — current infrastructure (greenfield or brownfield), logical architecture and migration requirements, application-specific information (especially for web apps)
- **Performance benchmarks** — application performance requirements, data transfer requirements, rightsizing and resizing recommendations
- **DevOps** — source repository, coding language, code redesign vs backward compatibility, code deployment process

### AKS landing-zone design areas (required)

The auditor will explicitly check that the design addresses (or documents customer-justified deviation from):

- **Identity & Access Management (IAM) and RBAC**, data sovereignty and encryption, application security, auditing
- **Network architecture** — hub-spoke separation for performance + security
- **Security products** — Azure security services / Microsoft 365 / 3P
- **Governance tooling** — cost optimisation with budgets and alerts
- **Backup and recovery** for data retention
- **Regulatory compliance** (GDPR, HIPAA, etc.) implemented through multiple datacenter regions where required
- **Cluster RBAC** using Microsoft Entra ID identities in AKS
- **Continuous image vulnerability scanning** (Defender for Containers, Azure Container Registry, 3P)
- **Resource request limits** for pods; **namespaces** for isolation with **resource quotas** at namespace level
- **Application & cluster monitoring** with alerting (Azure Monitor / Container Insights)
- **Liveness & readiness probes**
- **Visualisation considerations** (dashboards)
- **Workload management**
- **Secrets** stored in a proper secret store (Azure Key Vault)
- **Cluster design document** — VM sizes for system + user node pools per app resource requirements; logical and physical isolation
- **Network design document** — networking plug-in choice, ingress controller choice (matched to SLOs), WAF for exposed apps (e.g. Azure Application Gateway), egress control (e.g. Azure Firewall)

---

## Required Evidence Checklist

Evidence for **3 unique customers** (last 12 months). **2 artifacts per customer** from the list below:

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | **Design Document** | PDF, Word | ⬜ |
| 2 | **Project Plan** | Project, PDF, Excel | ⬜ |
| 3 | **Functional Specifications** | PDF, Word | ⬜ |
| 4 | **Architectural Diagram** | PDF, Visio, draw.io | ⬜ |
| 5 | **Automated Tooling Reports** (e.g. WAR export, Defender posture, Policy compliance) | PDF, Excel | ⬜ |
| 6 | **Physical and Logical Diagrams** | PDF, Visio | ⬜ |

{{% alert type="tip" %}}
  Use the **HLD template** in
  [engagement/deliverables/hld-template](/docs/engagement/deliverables/hld-template) — it
  is pre-structured to cover every AKS landing-zone design area listed above, so a fully
  populated HLD usually satisfies items 1 and 4 in a single document.
{{% /alert %}}

---

## Evidence Guidance

### Application landscape section

Capture for each in-scope application:

- Current hosting (VM / on-prem / app service / other AKS)
- Tier (web / API / worker / batch / data)
- Stateful or stateless
- External dependencies
- Migration class (rehost / replatform / refactor / greenfield)

### Performance benchmarks

- Target RPS, p50 / p95 / p99 latency, max payload size
- Throughput targets for batch jobs
- Recommended node SKU + count per node pool
- Recommended Pod resource requests/limits and HPA / KEDA scalers

### DevOps section

- Source repo strategy (mono vs multi, branch model)
- Coding language(s)
- Backwards compatibility decisions (e.g. database migration strategy)
- CI/CD pipeline (build → unit test → image scan → sign → push → deploy via Flux / Argo)
- IaC strategy (Bicep / Terraform AVM / Helm chart layout)

### AKS landing-zone design areas — design content per area

| Area | What to document |
|---|---|
| IAM / RBAC | Entra ID integration, Entra group → namespace RBAC, Azure RBAC for Kubernetes, Workload Identity for pods |
| Network architecture | Hub-spoke / vWAN, private cluster, Private Link for control plane, Private DNS, ingress (App Gateway for Containers / NGINX / Istio), egress through Azure Firewall, FQDN allow-lists |
| Security | Defender for Containers (CWPP + posture), Azure Policy for AKS, Deployment Safeguards, image admission control, runtime threat detection |
| Backup | Backup for AKS (Microsoft) or Velero (CNCF), schedule, retention, cross-region copy |
| Regulatory | List applicable frameworks (GDPR / HIPAA / PCI / FedRAMP / EU sovereign), map controls to Azure Policy initiatives |
| Cluster RBAC | Entra ID groups → ClusterRoleBindings, JIT access via PIM |
| Image scanning | Defender for Containers, ACR Tasks, Notation / Notary v2 signing, SBOM via Syft / Trivy |
| Pod limits + namespaces | ResourceQuota, LimitRange, NetworkPolicy per namespace |
| Monitoring | Container Insights, Managed Prometheus, Managed Grafana, Log Analytics, action groups |
| Probes | Liveness + readiness for every workload; startupProbe for slow starters |
| Workload management | Helm vs Kustomize, Flux v2 (AKS extension) or Argo CD, app-of-apps pattern |
| Secrets | Azure Key Vault provider for Secrets Store CSI Driver, Workload Identity binding |
| Cluster design doc | System node pool (Standard_D-series, ≥3 nodes, taints for system workloads), user node pool(s) per workload class; AZ-spread |
| Network design doc | Azure CNI overlay / Cilium choice rationale, IPAM, ingress + WAF + egress design, service mesh decision |

### If customer deviates from any design area

Document the customer requirement, the deviation, and the customer-signed acceptance memo. This is **acceptable evidence** when called out.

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
| HLD covers 5 of 14 AKS design areas | Use the [HLD template](/docs/engagement/deliverables/hld-template) to fill the gaps |
| No network design doc (just a diagram) | Add written rationale for CNI choice, ingress, egress, mesh |
| No customer-justified deviation memo for skipped areas | Capture a 1-page signed memo per deviation |
| Performance benchmarks missing | Even one synthetic load test + headroom estimate is better than nothing |

