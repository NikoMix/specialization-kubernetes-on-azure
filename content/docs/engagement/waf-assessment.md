+++
title = "Well-Architected Framework Assessment for AKS"
linkTitle = "WAF Assessment"
description = "WAF assessment for AKS workloads with Reliability + Operational Excellence + Security weighted primary; feeds Module A.2.2 and Module B.3.2."
weight = 40
toc = true
+++

The scoring workbook below has one tab per pillar with 0–5 score dropdowns and a roll-up summary.

{{% alert type="tip" title="Download the workfile" %}}
{{< download href="templates/engagement/waf-assessment.xlsx" label="waf-assessment.xlsx" >}}
{{% /alert %}}

## When to use this

After [discovery](/docs/engagement/discovery-workshop), before deployment for Module A.2.2, and as
the per-workload review for Module B.3.2.

---

## Inputs

- Recommended [reference architecture](/docs/engagement/reference-architectures)
- Draft HLD
- Customer SLO / SLA targets
- Regulatory posture from the [qualification questionnaire](/docs/engagement/qualification-questionnaire)

---

## Pillar weighting for AKS

| Pillar | Weight | Why |
|---|---|---|
| **Reliability** | **Primary** | AKS upgrade strategy, multi-AZ / multi-region, PDBs, surge upgrade, Backup for AKS — most production-impacting decisions |
| **Operational Excellence** | **Primary** | GitOps, IaC, observability, runbooks, on-call — defines whether the platform is sustainable post-go-live |
| **Security** | **Primary** | Workload Identity, Defender for Containers, Azure Policy, image signing, network isolation — gating for regulated workloads |
| Performance Efficiency | Secondary | HPA / KEDA / Karpenter, node SKU fit — usually tractable after baseline |
| Cost Optimization | Secondary | Karpenter consolidation, Spot, savings plans, scale-to-zero — usually optimised post-go-live |

For B.3.2 evidence (2 pillars per customer), recommended pairs:

- **Baseline AKS engagement** → Reliability + Security
- **GitOps-heavy / platform engineering engagement** → Reliability + Operational Excellence
- **Regulated / secure baseline** → Security + Reliability

---

## Question bank — AKS-specific (mapped to Module B controls)

### Reliability

- Are node pools multi-AZ? Across which AZs? *(maps to B.3.1)*
- Multi-region — active/active or active/passive? Front Door + AGC? *(B.3.1)*
- Pod Disruption Budgets in place for all workloads? *(B.3.1)*
- Upgrade strategy — planned maintenance + surge upgrade + node-image upgrade cadence? *(B.5.2)*
- Backup for AKS configured? Cross-region copy? DR drill cadence? *(B.5.2)*
- HPA / KEDA configured per workload? *(B.3.1)*
- Health probes (liveness / readiness / startup) for every workload? *(B.3.1)*

### Operational Excellence

- GitOps — Flux v2 (AKS extension) or Argo CD? *(B.3.1)*
- IaC — Bicep / Terraform / AVM? *(A.3.1)*
- Cluster baseline reproducible from IaC? *(A.3.1)*
- On-call rota with documented escalation? *(B.5.2)*
- Runbooks — cluster lifecycle, node image, blue/green, secret rotation, DR drill? *(B.5.2)*
- Observability — Container Insights, Managed Prometheus, Managed Grafana? *(B.3.1)*
- SLO definitions with burn-rate alerts? *(B.5.2)*

### Security

- Workload Identity for pods? *(B.3.1)*
- Private cluster + Private Link for control plane? *(B.3.1)*
- Defender for Containers — CWPP + posture + runtime? *(A.2.1, B.3.1)*
- Azure Policy for AKS / Gatekeeper / Deployment Safeguards? *(A.2.1, B.3.1)*
- Image signing (Notation / Notary v2) + SBOM (Syft / Trivy)? *(B.3.1)*
- Secrets in Azure Key Vault via CSI driver? *(B.3.1)*
- NetworkPolicy per namespace? *(B.3.1)*
- Egress through Azure Firewall with FQDN allow-list? *(B.3.1)*

---

## Scoring rubric

| Score | Meaning |
|---|---|
| 0 | Not addressed |
| 1 | Acknowledged in design but not yet implemented |
| 2 | Partial — implemented in non-prod |
| 3 | Implemented in prod for some workloads |
| 4 | Implemented in prod for all workloads with monitoring |
| 5 | Implemented + tested + runbook-documented + part of upgrade plan |

Target ≥ 3 across primary pillars before go-live; ≥ 4 by hypercare exit.

---

## "AKS Review" workflow

Run alongside the official Azure Well-Architected Review to produce a single export:

1. Run the [Azure Well-Architected Review](https://learn.microsoft.com/assessments/azure-architecture-review/) — pick the 2 primary pillars for the workload
2. Export Defender for Cloud Secure Score (Defender for Containers section) for the customer subscription
3. Export Container Insights health summary for the cluster
4. Export Azure Advisor Reliability Review for the cluster
5. Combine into a single PDF artifact — this satisfies B.3.2 evidence

{{% alert type="tip" %}}
  The combined artifact also serves as a strong A.2.2 evidence proof point, provided the
  WAR portion was completed **before** the production deployment.
{{% /alert %}}

---

## Output

- Completed scoring sheet per workload (Excel / PDF)
- Recommendations backlog with owner + due date per finding
- Combined "AKS Review" PDF — evidence for B.3.2 and A.2.2

---

## Reuse & contribute back

Add new questions when a real engagement surfaces a gap (e.g., confidential containers,
service mesh mTLS, AKS Automatic specific patterns). Submit a PR with the new question
and the WAF pillar / Module B control it maps to.

