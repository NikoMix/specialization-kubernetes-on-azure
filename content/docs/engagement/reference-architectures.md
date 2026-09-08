+++
title = "Reference Architectures"
description = "Catalogue of AKS / ACA / Arc reference architectures with when-to-use guidance, IaC links, and known gotchas."
weight = 60
toc = true
+++

## When to use this

After the [qualification questionnaire](/docs/engagement/qualification-questionnaire) — pick the
reference architecture that best matches the customer signal, then customise in the
[HLD](/docs/engagement/deliverables/hld-template).

---

## Catalogue

### 1. AKS Baseline

**When to use:** First production AKS workload, single region, baseline security.

| Aspect | Detail |
|---|---|
| Cluster | Private cluster optional; managed identity; Entra ID integration |
| Node pools | 1 system + 1+ user; multi-AZ; Standard_D-series defaults |
| Networking | Azure CNI overlay; NGINX or App Gateway for Containers; egress via Azure Firewall |
| Security | Defender for Containers, Workload Identity, Azure Policy add-on |
| Observability | Container Insights, Managed Prometheus, Managed Grafana |
| GitOps | Flux v2 AKS extension |
| Reference | [AKS baseline reference architecture](https://learn.microsoft.com/azure/architecture/reference-architectures/containers/aks/baseline-aks) |
| IaC | [AKS Construction Helper](https://azure.github.io/AKS-Construction/), [AKS LZ Accelerator Bicep](https://github.com/Azure/AKS-Landing-Zone-Accelerator) |
| Common gotchas | IPAM exhaustion with classic CNI; ingress TLS rotation; Defender for Containers cost surprises |

### 2. AKS Secure Baseline (regulated workloads)

**When to use:** PCI-DSS, HIPAA, FedRAMP, EU sovereign, FSI; strict network isolation.

| Aspect | Detail |
|---|---|
| Cluster | Private cluster; control-plane via Private Link; bastion-only access |
| Node pools | Multi-AZ; CIS-hardened images; confidential containers optional |
| Networking | Hub-spoke; Azure Firewall egress with FQDN allow-list; Private DNS; no public endpoints |
| Security | Defender for Containers (CWPP + posture + runtime); Azure Policy initiative with regulatory bundle; image signing (Notation); SBOM; admission control |
| Identity | Workload Identity for all pods; Entra PIM JIT for cluster admin |
| Observability | Container Insights + Sentinel integration |
| Reference | [AKS baseline for PCI-DSS 3.2.1](https://learn.microsoft.com/azure/architecture/reference-architectures/containers/aks-pci/aks-pci-intro) |
| Common gotchas | Egress allow-list maintenance, image signing key rotation, private control-plane DNS resolution from peered VNets |

### 3. AKS Multi-Region (mission-critical)

**When to use:** Active/active or active/passive; HA across paired Azure regions.

| Aspect | Detail |
|---|---|
| Cluster | One AKS cluster per region; identical baseline |
| Traffic | Azure Front Door + Application Gateway for Containers; health-probe-driven failover |
| Data | Cosmos DB multi-region writes / Azure SQL DB auto-failover groups / Storage GRS |
| Disaster recovery | Backup for AKS cross-region; documented RTO / RPO; periodic DR drill |
| Reference | [AKS mission-critical reference](https://learn.microsoft.com/azure/architecture/reference-architectures/containers/aks-mission-critical/mission-critical-intro) |
| Common gotchas | Data consistency under failover, image registry replication via geo-replicated ACR, identity tenancy across regions |

### 4. AKS Landing-Zone Accelerator

**When to use:** Enterprise customer wanting full CAF/ALZ alignment from day one.

| Aspect | Detail |
|---|---|
| Cluster | Multi-AZ; Workload Identity; private cluster |
| Networking | Hub-spoke / vWAN; Azure Bastion; Azure Firewall Premium; Private DNS zones |
| Governance | CAF-aligned policy initiative; tags; naming; resource locks |
| IaC | **Bicep** or **Terraform** or **Portal** flavour (all V2.5.1-accepted for A.3.1) |
| Reference | [AKS landing-zone accelerator](https://learn.microsoft.com/azure/cloud-adoption-framework/scenarios/aks/landing-zone-accelerator) |
| Common gotchas | First deploy time, ALZ Accelerator IaC drift over time, Bicep vs Terraform team skill split |

### 5. Azure Container Apps reference

**When to use:** APIs, jobs, microservices that don't need cluster admin; scale-to-zero
desirable; team doesn't want to operate a cluster.

| Aspect | Detail |
|---|---|
| Compute | ACA environment (Consumption or Dedicated workload profile) |
| Networking | VNet-integrated; internal or external ingress; Private Link |
| Scaling | KEDA-based scale-to-zero; HTTP, queue, custom triggers |
| Identity | Managed identity; Entra integration |
| Reference | [Microservices with Azure Container Apps](https://learn.microsoft.com/azure/architecture/example-scenario/serverless/microservices-with-container-apps) |
| Common gotchas | Stateful workloads unsuited, GPU support limitations, Dapr complexity if not needed |

### 6. AKS on Azure Local / AKS enabled by Azure Arc

**When to use:** Edge, disconnected, sovereign, or on-prem requirements.

| Aspect | Detail |
|---|---|
| Compute | AKS on Azure Local (formerly AKS on Azure Stack HCI) or AKS Edge Essentials |
| Arc | Cluster Arc-enabled; Flux v2 + Azure Policy via Arc extensions |
| Identity | Entra ID via Arc or local; Workload Identity preview where supported |
| Observability | Container Insights via Arc |
| Reference | [AKS on Azure Local docs](https://learn.microsoft.com/azure/aks/hybrid/) |
| Common gotchas | Air-gapped image pull, certificate management, lifecycle of Arc extensions, local Kubernetes version skew with Azure-managed AKS |

---

## Decision shortcut

{{% alert type="note" %}}
  Use this only as a starting point — the
  [qualification questionnaire](/docs/engagement/qualification-questionnaire) is authoritative.
{{% /alert %}}

| Customer signal | Pick |
|---|---|
| First prod AKS, single region | **AKS Baseline** |
| Regulated, private, strict egress | **AKS Secure Baseline** |
| HA across regions, mission-critical | **AKS Multi-Region** |
| Enterprise, full CAF alignment | **AKS Landing-Zone Accelerator** |
| API / jobs / microservices, scale-to-zero | **Azure Container Apps** |
| Edge / disconnected / sovereign | **AKS on Azure Local / Arc** |

---

## Reuse & contribute back

When you deliver an architecture variant that recurs (e.g., AKS Automatic for greenfield
SaaS, GPU node pools for inference, vCluster for hard multi-tenancy), add it to this
catalogue with the same template.

