+++
title = "Overview"
description = "What is the Kubernetes on Microsoft Azure Advanced Specialization, who is it for, and why pursue it?"
weight = 10
toc = true
+++

## What is the Kubernetes on Microsoft Azure Advanced Specialization?

The **Kubernetes on Microsoft Azure Advanced Specialization** is a Microsoft Partner credential that validates deep technical and delivery capability in designing, deploying, and operating Kubernetes workloads on Azure — primarily **Azure Kubernetes Service (AKS)** and **Azure Red Hat OpenShift (ARO)**, with adjacent coverage of **Azure Container Apps**, **AKS enabled by Azure Arc**, and **AKS on Azure Local**.

The current checklist is **V2.5.1**, active **Jan 1 – Jun 30, 2026**.

It signals to customers and Microsoft that your organisation:

- Has **proven delivery capability** for production Kubernetes workloads on Azure
- Employs **certified Kubernetes engineers** (CKA / CKAD / OpenShift)
- Follows a **consistent assessment → design → delivery → validation → post-deployment** methodology
- Has passed a rigorous **third-party audit** validating both processes and customer outcomes

{{% alert type="tip" %}}
  Partners who hold Advanced Specializations appear higher in the Microsoft Partner Finder,
  qualify for additional co-sell benefits, and gain access to Microsoft-funded marketing programmes.
{{% /alert %}}

## Who is this for?

| Persona | Why this matters |
|---|---|
| **Platform engineer / SRE** | Primary build-and-operate role for AKS — owns the cluster baseline, GitOps repos, runbooks |
| **Cloud-native application architect** | Designs workloads against the AKS baseline / secure baseline / multi-region reference architectures |
| **Security architect** | Owns Defender for Containers posture, Azure Policy for AKS / Gatekeeper, Workload Identity |
| **Delivery / engagement lead** | Sequences the engagement (assess → design → pilot → prod → hypercare) and owns audit evidence |

## Why pursue this specialization?

| Benefit | Details |
|---|---|
| **Differentiation** | Stand out in a crowded AKS-services market with a verifiable, audited credential |
| **Co-sell eligibility** | Unlock priority co-sell referrals from Microsoft field sellers for AKS / ARO opportunities |
| **Marketing assets** | Use the specialization badge in Partner Finder, AppSource, and proposal collateral |
| **Customer confidence** | Demonstrate credibility backed by an independent audit |

## How this guide helps

This repository is structured as an **engagement toolkit**, not just an audit cheat-sheet. Each page maps to a specific engagement phase or audit control and contains:

1. **What the auditor checks** — exact criteria from the V2.5.1 checklist
2. **Required evidence** — a structured checklist of accepted document types
3. **Evidence guidance** — how to actually produce the artifact (with Azure / AKS specifics)
4. **Common gaps** — what the auditor most often rejects, and how to avoid it

The **Engagement Playbook** adds the parts the audit doesn't enforce but customers expect: a qualification questionnaire, discovery workshop, reference-architecture catalogue, and customer deliverable templates (HLD, LLD, runbook, KT, hypercare).

## Specialization scope

| Module | Scope |
|---|---|
| **Module A – Azure Essentials Cloud Foundation** | Generic Azure adoption controls (waiver if passed in the last 2 years) |
| **Module B – Kubernetes on Microsoft Azure** | Workload-specific controls — certification, assessment, design, WAR, delivery, validation, post-deployment |

## Key Azure & CNCF services in scope

| Layer | Services |
|---|---|
| Compute | AKS, AKS Automatic, AKS node autoprovisioning (Karpenter), virtual nodes / ACI, Azure Container Apps, AKS Edge Essentials, AKS enabled by Azure Arc on Azure Local, Azure Red Hat OpenShift |
| Registry & supply chain | Azure Container Registry, ACR Tasks, Notation / Notary v2 signing, SBOMs (Syft / Trivy), Defender for Containers vulnerability scanning |
| Networking | Azure CNI overlay, Azure CNI Powered by Cilium, Application Gateway for Containers, Azure Front Door, Azure Firewall, Private Link, Istio service mesh add-on |
| Identity & secrets | Microsoft Entra Workload ID, AKS-managed Entra integration, Azure RBAC for Kubernetes, Azure Key Vault provider for Secrets Store CSI Driver |
| Storage | Azure Disks CSI, Azure Files CSI, Azure Blob CSI, Azure Container Storage |
| GitOps & lifecycle | Flux v2 (AKS extension), Argo CD, Bicep / Terraform AVM cluster baselines, planned maintenance + node-image upgrade |
| Policy & governance | Azure Policy for AKS (Gatekeeper), Deployment Safeguards, AKS landing-zone accelerator, CAF Containers scenario |
| Observability | Azure Monitor Container Insights, Managed Prometheus, Managed Grafana, Log Analytics, Microsoft Sentinel |
| Security & compliance | Defender for Containers (CWPP + posture), Defender for Cloud secure score, Confidential containers on AKS |
| Resilience | Multi-zone node pools, multi-region AKS with Front Door, Backup for AKS / Velero |

## Related resources

- [Microsoft Partner Center – Specializations](https://partner.microsoft.com/en-us/partnership/specialization)
- [Solutions Partner for Digital & App Innovation (Azure)](https://partner.microsoft.com/en-us/partnership/solutions-partner/digital-and-app-innovation-azure)
- [Solutions Partner for Data & AI (Azure)](https://partner.microsoft.com/en-us/partnership/solutions-partner/data-and-ai-azure)
- [AKS baseline reference architecture](https://learn.microsoft.com/azure/architecture/reference-architectures/containers/aks/baseline-aks)
- [AKS landing-zone accelerator](https://learn.microsoft.com/azure/cloud-adoption-framework/scenarios/aks/landing-zone-accelerator)

