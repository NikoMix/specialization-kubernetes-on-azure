+++
title = "High-Level Design (HLD) Template"
linkTitle = "HLD Template"
description = "Fill-in template for the AKS engagement HLD — cluster topology, networking, identity, GitOps, observability, security, DR."
weight = 10
toc = true
+++

The Word version contains all 14 sections below with italic prompts to replace.

{{% alert type="tip" title="Download the workfile" %}}
{{< download href="templates/deliverables/hld-template.docx" label="hld-template.docx" >}}
{{% /alert %}}

## When to use this

Authored during **Design** phase, after [discovery](/docs/engagement/discovery-workshop) and the
chosen [reference architecture](/docs/engagement/reference-architectures). Signed off by the
customer before Build phase starts.

---

## Inputs

- [Qualification questionnaire](/docs/engagement/qualification-questionnaire) results
- [Discovery workshop](/docs/engagement/discovery-workshop) decision log
- Chosen [reference architecture](/docs/engagement/reference-architectures)
- Customer SLO / SLA targets

---

## Template

### 1. Executive summary

- Business outcome
- Scope (in / out)
- Engagement timeline summary

### 2. Workload landscape

- Workload inventory (name, class, owner, target environment)
- Stateful dependencies (data stores, queues, caches)
- Traffic profile (RPS, latency, regions)
- Multi-tenancy model

### 3. Azure landing zone

- Subscription model (platform / landing zone / sandbox)
- Management group hierarchy
- Tags + naming standard
- Policy initiative reference

### 4. AKS cluster topology

| Aspect | Decision |
|---|---|
| Cluster count | (single / per env / per region) |
| Cluster SKU | (Standard / Automatic) |
| Kubernetes version | |
| Private / public control plane | |
| Node pool layout | (system + user pools, SKUs, AZ spread) |
| Node autoscaling | (Cluster Autoscaler / Karpenter NAP) |
| Windows / GPU / confidential | |

### 5. Networking

- VNet + subnet IPAM plan
- CNI choice (Azure CNI overlay / dynamic IP / Cilium)
- Ingress (App Gateway for Containers / NGINX / Istio)
- Egress (Azure Firewall, allow-listed FQDNs)
- Service mesh (Istio add-on / OSM-legacy / none)
- DNS (private DNS zones, custom domains)

### 6. Identity & RBAC

- Entra ID integration
- Cluster admin access (PIM JIT)
- Entra group → namespace RBAC mapping
- Workload Identity model (federated credentials per workload)

### 7. Security baseline

- Defender for Containers scope
- Azure Policy for AKS initiative
- Deployment Safeguards level
- Image signing & SBOM in CI
- Admission control
- Secrets via Key Vault CSI

### 8. Observability

- Container Insights config
- Managed Prometheus + Managed Grafana
- Log Analytics workspace + retention
- SLO definitions per workload
- Alerting + action groups
- Sentinel integration (if applicable)

### 9. GitOps & app lifecycle

- Tool (Flux v2 AKS extension / Argo CD)
- Repo strategy (apps / infra / config)
- Promotion model (PR-based, branch-per-env, app-of-apps)
- Secret management in Git (sealed-secrets / external-secrets / SOPS)

### 10. Resilience & DR

- Multi-AZ posture
- Multi-region posture
- Backup for AKS schedule + retention
- DR RTO / RPO + drill cadence
- PDB / probe standards

### 11. Cost model

- Node SKU mix + on-demand vs Spot vs Savings Plan
- Karpenter / KEDA consolidation strategy
- Cost allocation (tags, namespaces, AKS cost analysis)

### 12. Open decisions & risks

- Tracker pulled from [discovery workshop](/docs/engagement/discovery-workshop) open items

### 13. RACI

- Build / cutover / day-2 RACI per the [offering one-pager](/docs/engagement/offering-one-pager)

### 14. Sign-off

- Customer technical sponsor
- Customer business sponsor
- Partner engagement lead

---

## Output

Signed HLD PDF — primary evidence for B.3.1.

---

## Reuse & contribute back

When a section is consistently empty or insufficient across engagements, propose a PR
to revise the template. Variants per reference architecture (baseline vs secure baseline
vs multi-region) are welcome as siblings of this file.

