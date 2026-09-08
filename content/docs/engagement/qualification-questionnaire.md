+++
title = "Customer Qualification Questionnaire"
linkTitle = "Qualification Questionnaire"
description = "Structured questionnaire to qualify a Kubernetes on Azure engagement — workload profile, multi-tenancy, regulatory posture, identity, hybrid/edge, existing maturity."
weight = 20
toc = true
+++

The fill-in Word version mirrors the sections below — use it when running the call live.

{{% alert type="tip" title="Download the workfile" %}}
{{< download href="templates/engagement/qualification-questionnaire.docx" label="qualification-questionnaire.docx" >}}
{{% /alert %}}

## When to use this

Use during the **first qualification call** with a prospective customer. Output drives
the engagement length, the reference-architecture choice, and pricing.

---

## Inputs

- Customer technical sponsor + business sponsor on the call (or async written replies)
- Read-only access (or a screen-share) to existing Azure subscription is helpful

---

## Section 1 — Workload profile

| # | Question | Answer |
|---|---|---|
| 1.1 | What workload class? (stateless web / stateful / batch / event-driven / AI inference / other) | |
| 1.2 | Approx number of in-scope workloads? | |
| 1.3 | Total expected pod count at peak? | |
| 1.4 | Stateful: which data stores? (Cosmos DB, Azure SQL, Postgres, Redis, Kafka, ...) | |
| 1.5 | GPU workloads? If yes, which VM SKUs? | |
| 1.6 | Windows containers? | |

## Section 2 — Multi-tenancy

| # | Question | Answer |
|---|---|---|
| 2.1 | Tenant model — cluster-per-tenant / namespace-per-tenant / single-tenant? | |
| 2.2 | How many tenants? | |
| 2.3 | Tenant isolation requirements — soft (namespace + RBAC) / hard (network policy + vCluster / separate cluster)? | |
| 2.4 | Tenant onboarding rate? | |

## Section 3 — Regulatory posture

| # | Question | Answer |
|---|---|---|
| 3.1 | Applicable frameworks (GDPR / HIPAA / PCI-DSS / FedRAMP / EU sovereign / other) | |
| 3.2 | Data residency / sovereignty requirements | |
| 3.3 | Customer's audit cadence | |
| 3.4 | Existing security tooling (Defender for Cloud / 3P CNAPP) | |
| 3.5 | Confidential containers required? | |

## Section 4 — Identity, network & security

| # | Question | Answer |
|---|---|---|
| 4.1 | Identity provider for cluster RBAC (Entra ID / Okta / other) | |
| 4.2 | Public or private cluster? | |
| 4.3 | Hybrid connectivity (ExpressRoute / VPN / none) | |
| 4.4 | Egress control required via Azure Firewall / 3P? | |
| 4.5 | Ingress preference (App Gateway for Containers / NGINX / Istio mesh / other) | |
| 4.6 | Image signing / SBOM required? | |
| 4.7 | Secrets store (Key Vault via CSI driver / other) | |

## Section 5 — Hybrid / edge / sovereign

| # | Question | Answer |
|---|---|---|
| 5.1 | Edge or on-prem nodes required? (AKS on Azure Local / AKS Edge Essentials / Arc-enabled) | |
| 5.2 | Disconnected / air-gapped operation? | |
| 5.3 | Sovereign cloud (Gov / China / EU sovereign cloud)? | |

## Section 6 — Existing platform & DevOps maturity

| # | Question | Answer |
|---|---|---|
| 6.1 | Existing landing zone? (CAF aligned / ad hoc / none) | |
| 6.2 | IaC maturity (Bicep / Terraform / ARM / none) | |
| 6.3 | CI/CD platform (GitHub Actions / Azure DevOps / Jenkins / other) | |
| 6.4 | GitOps in use? (Flux / Argo CD / none) | |
| 6.5 | Container registry strategy (ACR / Harbor / 3P) | |
| 6.6 | Existing observability stack | |
| 6.7 | CKA / CKAD holders on customer side? | |

## Section 7 — Resilience & cost

| # | Question | Answer |
|---|---|---|
| 7.1 | Target SLO (availability / latency) | |
| 7.2 | Multi-region required at go-live or later? | |
| 7.3 | RTO / RPO targets | |
| 7.4 | Backup strategy (Backup for AKS / Velero / other) | |
| 7.5 | Cost target / commitment plan (Savings Plan / Reserved / Spot) | |

---

## Output

A completed questionnaire — used to:

- Pick the right [reference architecture](/docs/engagement/reference-architectures)
- Set engagement length and pricing in the [offering one-pager](/docs/engagement/offering-one-pager)
- Pre-populate the [HLD](/docs/engagement/deliverables/hld-template)
- Identify required skilling content for A.3.2

---

## Reuse & contribute back

Add a new section if a recurring customer signal isn't covered (e.g., FinOps cost
allocation, internal developer platform expectations, service mesh maturity).

