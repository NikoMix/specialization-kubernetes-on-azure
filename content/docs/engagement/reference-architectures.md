+++
title = "Reference Architectures"
linkTitle = "Reference Architectures"
description = "Verified catalogue of AKS / ARO / ACA / Arc reference architectures from the Azure Architecture Center, mapped to the audit controls they evidence."
weight = 60
toc = true
+++

## When to use this

Control **A.2.2** requires the partner to show alignment to *a reference architecture from
the Azure Architecture Center*, and **B.3.1** requires a Kubernetes-specific solution design
covering fourteen AKS landing-zone design areas. This page is the bridge: pick the
architecture that matches the customer signal, then customise it in the
[HLD](/docs/engagement/deliverables/hld-template).

After the [qualification questionnaire](/docs/engagement/qualification-questionnaire),
choose from the [decision shortcut](#decision-shortcut) below.

{{% alert type="warning" title="Link durability — re-check before every audit" %}}
Microsoft is **deleting** the Cloud Adoption Framework application landing-zone
accelerator articles. The AKS and Azure Red Hat OpenShift articles carry a banner stating
they will be removed on **30 September 2026**; the Azure Container Apps article was
already deleted in May 2026. The **GitHub accelerator repositories survive** the deletion.

Anchor evidence on the **Azure Architecture Center**, the **Well-Architected Framework**
and the **GitHub accelerator repos** — not on CAF article URLs. Every link on this page
was verified on **8 September 2026**.
{{% /alert %}}

---

## Catalogue

### 1. AKS — plan your design and operations (start here)

**When to use:** Always read first. This is Microsoft's designated replacement for the
deprecated CAF AKS landing-zone accelerator article, and it routes you between **AKS
Automatic** (now the default recommendation for production) and **AKS Standard / baseline**.

| Aspect | Detail |
|---|---|
| Reference | [AKS — Plan your design and operations](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/containers/aks-start-here) |
| AKS Automatic | [Introduction to AKS Automatic](https://learn.microsoft.com/en-us/azure/aks/intro-aks-automatic) |
| Evidences | A.2.2, B.3.1, B.5.2 |
| Note | There is no dedicated AKS Automatic *reference architecture*; cite the product docs and the baseline instead |

### 2. AKS Baseline

**When to use:** First production AKS workload, single region, baseline security. The single
most valuable citation for B.3.1 — it covers most of the fourteen design areas in one document.

| Aspect | Detail |
|---|---|
| Cluster | Private cluster optional; managed identity; Microsoft Entra ID integration |
| Node pools | 1 system + 1+ user; multi-AZ; Standard_D-series defaults |
| Networking | Azure CNI overlay; NGINX or Application Gateway for Containers; egress via Azure Firewall |
| Security | Defender for Containers, Workload Identity, Azure Policy add-on |
| Observability | Container Insights, Managed Prometheus, Managed Grafana |
| GitOps | Flux v2 AKS extension |
| Reference | [Baseline Architecture for an AKS Cluster](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/containers/aks/baseline-aks) |
| IaC | [mspnp/aks-baseline](https://github.com/mspnp/aks-baseline) · [AKS Landing Zone Accelerator](https://github.com/Azure/AKS-Landing-Zone-Accelerator) · [AKS Construction Helper](https://azure.github.io/AKS-Construction/) |
| Evidences | A.2.2, B.3.1, B.3.2, B.4.1 |
| Common gotchas | IPAM exhaustion with classic CNI; ingress TLS rotation; Defender for Containers cost surprises |

### 3. AKS regulated cluster (PCI DSS 4.0.1)

**When to use:** PCI-DSS, HIPAA, FedRAMP, EU sovereign, FSI; strict network isolation. Also
the best available pattern for any "regulatory compliance" design area.

| Aspect | Detail |
|---|---|
| Cluster | Private cluster; control plane via Private Link; bastion-only access |
| Node pools | Multi-AZ; hardened images; confidential containers optional |
| Networking | Hub-spoke; Azure Firewall egress with FQDN allow-list; Private DNS; no public endpoints |
| Security | Defender for Containers (CWPP + posture + runtime); Azure Policy regulatory initiative; image signing; SBOM; admission control |
| Identity | Workload Identity for all pods; Entra PIM JIT for cluster admin |
| Reference | [Introduction to AKS Regulated Cluster for PCI DSS 4.0.1](https://learn.microsoft.com/en-us/azure/aks/pci-intro) |
| Sub-articles | [Identity](https://learn.microsoft.com/en-us/azure/aks/pci-identity) · [Network](https://learn.microsoft.com/en-us/azure/aks/pci-network) · [Data](https://learn.microsoft.com/en-us/azure/aks/pci-data) · [Monitoring](https://learn.microsoft.com/en-us/azure/aks/pci-monitor) |
| Evidences | B.3.1 (regulatory compliance, data sovereignty, auditing), B.3.2 |
| ⚠️ IaC | **No regulated reference implementation currently exists** — the old `mspnp/aks-baseline-regulated` repo was removed and the docs say a replacement is "coming soon". Base on `mspnp/aks-baseline` |

### 4. AKS multi-region

**When to use:** Active/active or active/passive HA across paired Azure regions; data-residency
driven regional placement.

| Aspect | Detail |
|---|---|
| Cluster | One AKS cluster per region; identical baseline |
| Traffic | Azure Front Door + Application Gateway for Containers; health-probe-driven failover |
| Data | Cosmos DB multi-region writes / Azure SQL auto-failover groups / Storage GRS |
| Disaster recovery | Backup for AKS cross-region; documented RTO / RPO; periodic DR drill |
| Reference | [AKS baseline for multiregion clusters](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/containers/aks-multi-region/aks-multi-cluster) |
| Deployment models | [Multi-region deployment models for AKS](https://learn.microsoft.com/en-us/azure/aks/reliability-multi-region-deployment-models) |
| Evidences | B.3.1, B.3.2, B.5.1 |
| Common gotchas | Data consistency under failover; image registry replication via geo-replicated ACR; identity tenancy across regions |

### 5. Mission-critical workloads

**When to use:** Maximum-reliability workloads with an explicit availability target. The
baselines are AKS-based.

| Aspect | Detail |
|---|---|
| Reference | [Architecture pattern for mission-critical workloads](https://learn.microsoft.com/en-us/azure/well-architected/mission-critical/mission-critical-architecture-pattern) |
| Design areas | [Mission-critical workloads overview](https://learn.microsoft.com/en-us/azure/well-architected/mission-critical/mission-critical-overview) |
| Networking | [Networking and connectivity](https://learn.microsoft.com/en-us/azure/well-architected/mission-critical/mission-critical-networking-connectivity) |
| IaC | [Azure/Mission-Critical](https://github.com/Azure/Mission-Critical) · [Azure/Mission-Critical-Connected](https://github.com/Azure/Mission-Critical-Connected) |
| Evidences | B.3.1, B.3.2 |
| ⚠️ Note | The former AKS-specific `aks-mission-critical` article set **no longer exists**. Cite the Well-Architected pattern page instead |

### 6. AKS Landing-Zone Accelerator (CAF alignment)

**When to use:** Enterprise customer wanting full CAF / ALZ alignment from day one. Strongest
pairing with **A.3.1**.

| Aspect | Detail |
|---|---|
| Cluster | Multi-AZ; Workload Identity; private cluster |
| Networking | Hub-spoke / vWAN; Azure Bastion; Azure Firewall Premium; Private DNS zones |
| Governance | CAF-aligned policy initiative; tags; naming; resource locks |
| IaC | **Bicep**, **Terraform** or **Portal** flavour — all three are V2.5.1-accepted for A.3.1 |
| IaC repo | [Azure/AKS-Landing-Zone-Accelerator](https://github.com/Azure/AKS-Landing-Zone-Accelerator) — survives the article deletion |
| Platform ALZ | [Deploy Azure Landing Zones](https://learn.microsoft.com/en-us/azure/architecture/landing-zones/landing-zone-deploy) · [Implementation options](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/ready/landing-zone/implementation-options) |
| Evidences | A.3.1, B.3.1 |
| ⚠️ Article | The CAF article at [`/scenarios/app-platform/aks/landing-zone-accelerator`](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/scenarios/app-platform/aks/landing-zone-accelerator) is **deprecated and removed on 30 September 2026**. Cite the GitHub repo and [aks-start-here](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/containers/aks-start-here) instead |

### 7. Azure Red Hat OpenShift (ARO)

**When to use:** Customer standardised on OpenShift, or Red Hat-centric enterprise. **B.4.1
explicitly accepts ARO delivery alongside AKS**, so this belongs in the catalogue.

| Aspect | Detail |
|---|---|
| Reference | [ARO in the Financial Services Industry](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/containers/aro/azure-redhat-openshift-financial-services-workloads) |
| Product docs | [Introduction to Azure Red Hat OpenShift](https://learn.microsoft.com/en-us/azure/openshift/intro-openshift) |
| Private cluster | [Create an ARO 4 private cluster](https://learn.microsoft.com/en-us/azure/openshift/howto-create-private-cluster-4x) |
| IaC repo | [Azure/ARO-Landing-Zone-Accelerator](https://github.com/Azure/ARO-Landing-Zone-Accelerator) — survives the article deletion |
| Evidences | B.3.1, B.4.1 |
| ⚠️ Gap | There is **no ARO baseline architecture** in the Azure Architecture Center. ARO evidence must lean on the financial-services architecture, the product docs and the GitHub accelerator |

### 8. Azure Container Apps

**When to use:** APIs, jobs and microservices that don't need cluster admin; scale-to-zero
desirable; the team does not want to operate a cluster.

| Aspect | Detail |
|---|---|
| Compute | ACA environment (Consumption or Dedicated workload profile) |
| Networking | VNet-integrated; internal or external ingress; Private Link |
| Scaling | KEDA-based scale-to-zero; HTTP, queue and custom triggers |
| Identity | Managed identity; Microsoft Entra integration |
| Reference | [Deploy Microservices to Azure Container Apps](https://learn.microsoft.com/en-us/azure/architecture/example-scenario/serverless/microservices-with-container-apps) |
| With Dapr | [Deploy Microservices with ACA and Dapr](https://learn.microsoft.com/en-us/azure/architecture/example-scenario/serverless/microservices-with-container-apps-dapr) |
| Multitenancy | [ACA in a multitenant solution](https://learn.microsoft.com/en-us/azure/architecture/guide/multitenant/service/container-apps) |
| WAF guide | [Architecture Best Practices for Azure Container Apps](https://learn.microsoft.com/en-us/azure/well-architected/service-guides/azure-container-apps) |
| IaC repo | [Azure/aca-landing-zone-accelerator](https://github.com/Azure/aca-landing-zone-accelerator) |
| Evidences | B.3.1, B.3.2, B.4.1 |
| Common gotchas | Stateful workloads unsuited; GPU support limitations; Dapr complexity if not needed |

### 9. AKS on Azure Local / Arc-enabled Kubernetes

**When to use:** Edge, disconnected, sovereign or on-premises requirements.

| Aspect | Detail |
|---|---|
| AKS on Azure Local | [AKS Baseline Architecture for AKS on Azure Local](https://learn.microsoft.com/en-us/azure/architecture/example-scenario/hybrid/aks-baseline) |
| Operating apps | [Deploy and operate apps with AKS enabled by Azure Arc on Azure Local](https://learn.microsoft.com/en-us/azure/architecture/example-scenario/hybrid/aks-hybrid-azure-local) |
| Arc-enabled Kubernetes | [Manage and Deploy Kubernetes in Azure Arc](https://learn.microsoft.com/en-us/azure/architecture/hybrid/arc-hybrid-kubernetes) |
| Edge decision guide | [Choose a Kubernetes at the edge compute option](https://learn.microsoft.com/en-us/azure/architecture/operator-guides/aks/choose-kubernetes-edge-compute-option) |
| Product docs | [AKS Hybrid and Edge](https://learn.microsoft.com/en-us/azure/aks-hybrid-edge/) |
| Arc design areas | [Identity and access management](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/scenarios/hybrid/arc-enabled-kubernetes/eslz-arc-kubernetes-identity-access-management) · [CI/CD and GitOps](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/scenarios/hybrid/arc-enabled-kubernetes/eslz-arc-kubernetes-cicd-gitops-disciplines) |
| Evidences | B.3.1, B.4.1, B.5.1 |
| Common gotchas | Air-gapped image pull; certificate management; Arc extension lifecycle; Kubernetes version skew against Azure-managed AKS |

### 10. Microservices on AKS

**When to use:** The customer's application landscape is (or is becoming) microservices —
the B.3.1 "application landscape" area.

| Aspect | Detail |
|---|---|
| Baseline | [Microservices Architecture on AKS](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/containers/aks-microservices/aks-microservices) |
| Advanced | [Advanced AKS Microservices Architecture](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/containers/aks-microservices/aks-microservices-advanced) — network policies, pod autoscaling, distributed tracing, resource quotas |
| Multitenancy | [AKS in a multitenant solution](https://learn.microsoft.com/en-us/azure/architecture/guide/multitenant/service/aks) |
| Ingress | [Application Gateway for Containers with a multitenant AKS cluster](https://learn.microsoft.com/en-us/azure/architecture/example-scenario/aks-agic/aks-agc) |
| Design method | [Design a microservices architecture](https://learn.microsoft.com/en-us/azure/architecture/microservices/design/) |
| Evidences | B.2.1, B.3.1, B.5.1 |

---

## B.3.1 design areas — citation per area

The auditor works through these one at a time. Each row is the canonical Microsoft citation
to place in the HLD next to your own design content.

| # | Design area | Citation |
|---|---|---|
| 1 | IAM / RBAC | [Entra ID and Kubernetes RBAC](https://learn.microsoft.com/en-us/azure/aks/kubernetes-rbac-entra-id) · [Entra ID authorization for the Kubernetes API](https://learn.microsoft.com/en-us/azure/aks/entra-id-authorization) |
| 2 | Network architecture (hub-spoke) | [Hub-spoke network topology](https://learn.microsoft.com/en-us/azure/architecture/networking/architecture/hub-spoke) · [Access the AKS API server](https://learn.microsoft.com/en-us/azure/architecture/security/access-azure-kubernetes-service-cluster-api-server) |
| 3 | Security products | [Defender for Containers](https://learn.microsoft.com/en-us/azure/defender-for-cloud/defender-for-containers-introduction) · [Cluster security best practices](https://learn.microsoft.com/en-us/azure/aks/operator-best-practices-cluster-security) |
| 4 | Governance / cost tooling | [Cost optimization best practices](https://learn.microsoft.com/en-us/azure/aks/best-practices-cost) · [Built-in Azure Policy definitions for AKS](https://learn.microsoft.com/en-us/azure/aks/policy-reference) |
| 5 | Backup and recovery | [AKS backup and recovery](https://learn.microsoft.com/en-us/azure/architecture/operator-guides/aks/aks-backup-and-recovery) · [What is AKS Backup?](https://learn.microsoft.com/en-us/azure/backup/azure-kubernetes-service-backup-overview) |
| 6 | Regulatory compliance | [AKS regulated cluster for PCI DSS](https://learn.microsoft.com/en-us/azure/aks/pci-intro) |
| 7 | Cluster RBAC via Entra ID | [Entra ID and Kubernetes RBAC](https://learn.microsoft.com/en-us/azure/aks/kubernetes-rbac-entra-id) |
| 8 | Continuous image vulnerability scanning | [Vulnerability management for containers](https://learn.microsoft.com/en-us/azure/defender-for-cloud/agentless-vulnerability-assessment-azure) · [DevSecOps on AKS](https://learn.microsoft.com/en-us/azure/architecture/guide/devsecops/devsecops-on-aks) · [ACR content trust](https://learn.microsoft.com/en-us/azure/container-registry/container-registry-content-trust) |
| 9 | Pod limits, namespaces, quotas | [Basic scheduler features in AKS](https://learn.microsoft.com/en-us/azure/aks/operator-best-practices-scheduler) · [Advanced scheduler features](https://learn.microsoft.com/en-us/azure/aks/operator-best-practices-advanced-scheduler) |
| 10 | Monitoring and alerting | [Monitor AKS](https://learn.microsoft.com/en-us/azure/aks/monitor-aks) |
| 11 | Liveness / readiness probes | [Basic scheduler features in AKS](https://learn.microsoft.com/en-us/azure/aks/operator-best-practices-scheduler) |
| 12 | Visualisation | [Monitor AKS](https://learn.microsoft.com/en-us/azure/aks/monitor-aks) (Managed Grafana section) |
| 13 | Workload management (GitOps) | [GitOps for AKS](https://learn.microsoft.com/en-us/azure/architecture/example-scenario/gitops-aks/gitops-blueprint-aks) · [GitOps with Flux v2](https://learn.microsoft.com/en-us/azure/azure-arc/kubernetes/conceptual-gitops-flux2) |
| 14 | Secrets in Key Vault | [Key Vault provider for Secrets Store CSI Driver](https://learn.microsoft.com/en-us/azure/aks/csi-secrets-store-driver) |
| — | Cluster design (node pools, isolation) | [AKS baseline](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/containers/aks/baseline-aks) · [AKS in a multitenant solution](https://learn.microsoft.com/en-us/azure/architecture/guide/multitenant/service/aks) |
| — | Network design (CNI, ingress, WAF, egress) | [CNI networking overview](https://learn.microsoft.com/en-us/azure/aks/concepts-network-cni-overview) · [Application routing add-on](https://learn.microsoft.com/en-us/azure/aks/app-routing) · [Front Door to secure AKS workloads](https://learn.microsoft.com/en-us/azure/architecture/example-scenario/aks-front-door/aks-front-door) · [Azure Firewall to protect AKS](https://learn.microsoft.com/en-us/azure/architecture/guide/aks/aks-firewall) |

---

## Assessment and platform selection (B.2.1)

| Purpose | Citation |
|---|---|
| Choose the container platform | [Choose an Azure container service](https://learn.microsoft.com/en-us/azure/architecture/guide/choose-azure-container-service) · [Architectural considerations](https://learn.microsoft.com/en-us/azure/architecture/guide/container-service-general-considerations) |
| Dependency mapping / assessment tooling | [About Azure Migrate](https://learn.microsoft.com/en-us/azure/migrate/migrate-services-overview?view=migrate) |
| Cross-cloud migration | [AKS for Amazon EKS professionals](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/eks-to-aks/) · [Migrate from EKS to AKS](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/eks-to-aks/migrate) |
| Orchestration choice rationale | [Container orchestration for microservices](https://learn.microsoft.com/en-us/azure/architecture/microservices/design/orchestration) |

---

## Well-Architected companions (A.2.2, B.3.2)

| Purpose | Citation |
|---|---|
| The review export both controls require | [Azure Well-Architected Review](https://learn.microsoft.com/en-us/assessments/azure-architecture-review/) |
| Pillar-by-pillar AKS checklist | [Architecture best practices for AKS](https://learn.microsoft.com/en-us/azure/well-architected/service-guides/azure-kubernetes-service) |
| Pillar-by-pillar ACA checklist | [Architecture best practices for Azure Container Apps](https://learn.microsoft.com/en-us/azure/well-architected/service-guides/azure-container-apps) |
| Azure Local platform | [Architecture best practices for Azure Local](https://learn.microsoft.com/en-us/azure/well-architected/service-guides/azure-local) |

---

## Day-2 operations (B.5.1, B.5.2)

The Architecture Center has a purpose-built operator guide set that maps almost one-to-one
onto B.5.2's required artifacts.

| B.5.2 artifact | Citation |
|---|---|
| Post-deployment operations hub | [AKS day-2 operations guide](https://learn.microsoft.com/en-us/azure/architecture/operator-guides/aks/day-2-operations-guide) |
| Triage runbook | [AKS operations triage](https://learn.microsoft.com/en-us/azure/architecture/operator-guides/aks/aks-triage-practices) |
| Platform currency / upgrades | [Patch and upgrade guidance](https://learn.microsoft.com/en-us/azure/architecture/operator-guides/aks/aks-upgrade-practices) |
| CI/CD release lifecycle | [Build a CI/CD pipeline for AKS with Azure Pipelines](https://learn.microsoft.com/en-us/azure/architecture/guide/aks/aks-cicd-azure-pipelines) · [Microservices CI/CD with Azure DevOps and Helm](https://learn.microsoft.com/en-us/azure/architecture/microservices/ci-cd-kubernetes) · [CI/CD with GitOps Flux v2](https://learn.microsoft.com/en-us/azure/azure-arc/kubernetes/conceptual-gitops-flux2-ci-cd) |
| Zero-downtime release | [Blue-green deployment of AKS clusters](https://learn.microsoft.com/en-us/azure/architecture/guide/aks/blue-green-deployment-for-aks) |
| Validation and testing (B.5.1) | [Troubleshoot network problems in AKS](https://learn.microsoft.com/en-us/azure/architecture/operator-guides/aks/troubleshoot-network-aks) · [High availability for multitier AKS applications](https://learn.microsoft.com/en-us/azure/architecture/guide/aks/aks-high-availability) |

---

## Decision shortcut

{{% alert type="note" %}}
Use this only as a starting point — the
[qualification questionnaire](/docs/engagement/qualification-questionnaire) is authoritative.
{{% /alert %}}

| Customer signal | Pick |
|---|---|
| First production AKS, single region | **AKS Baseline** |
| Greenfield, small platform team, wants managed defaults | **AKS Automatic** (via *plan your design and operations*) |
| Regulated, private, strict egress | **AKS regulated cluster (PCI DSS)** |
| HA across regions | **AKS multi-region** |
| Explicit availability target, maximum reliability | **Mission-critical workloads** |
| Enterprise, full CAF alignment | **AKS Landing-Zone Accelerator** |
| Standardised on OpenShift | **Azure Red Hat OpenShift** |
| APIs / jobs / microservices, scale-to-zero | **Azure Container Apps** |
| Edge / disconnected / sovereign | **AKS on Azure Local / Arc** |
| Hard multi-tenancy | **Microservices on AKS** + multitenancy guidance |

---

## Known gaps in Microsoft's catalogue

Being able to name these in the audit is better than being surprised by them.

| Gap | Consequence | What to cite instead |
|---|---|---|
| No **ARO baseline** architecture exists | B.4.1 ARO evidence has no canonical baseline | ARO financial-services architecture + ARO product docs + `Azure/ARO-Landing-Zone-Accelerator` |
| No **regulated-cluster reference implementation** | PCI IaC cannot be shown from Microsoft | `mspnp/aks-baseline` as the base, plus your own hardening |
| No **Azure Container Registry** reference architecture or WAF service guide | ACR design content has no single citation | [ACR geo-replication](https://learn.microsoft.com/en-us/azure/container-registry/container-registry-geo-replication) · [content trust](https://learn.microsoft.com/en-us/azure/container-registry/container-registry-content-trust) · the ACR section of the AKS baseline · [ACR connectivity triage](https://learn.microsoft.com/en-us/azure/architecture/operator-guides/aks/aks-triage-container-registry) |
| No **AKS Automatic** reference architecture | Greenfield designs cite product docs, not an architecture | [Introduction to AKS Automatic](https://learn.microsoft.com/en-us/azure/aks/intro-aks-automatic) + the AKS baseline |
| CAF **AKS / ARO LZA articles removed 30 Sep 2026** | Links rot mid-audit-cycle | The GitHub accelerator repos and the Architecture Center entry points |

---

## Reuse & contribute back

When you deliver an architecture variant that recurs (GPU node pools for inference,
vCluster for hard multi-tenancy, a sovereign-cloud variant), add it here with the same
table shape — and **verify every URL resolves before committing**. Four of the six links
originally in this catalogue had moved, 404'd or been deleted within a single audit cycle.

Useful extras:

- [Use AKS to host GPU-based workloads](https://learn.microsoft.com/en-us/azure/architecture/reference-architectures/containers/aks-gpu/gpu-aks)
- [Data streaming with AKS](https://learn.microsoft.com/en-us/azure/architecture/solution-ideas/articles/data-streaming-scenario)
- [AKS Construction Helper](https://github.com/Azure/AKS-Construction) — flexible baseline with a web configurator and CI/CD samples
