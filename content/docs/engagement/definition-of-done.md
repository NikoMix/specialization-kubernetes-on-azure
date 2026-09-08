+++
title = "Definition of Done"
description = "Engagement-level Definition of Done — when can we declare the AKS Platform Foundation engagement complete?"
weight = 70
toc = true
+++

The Word version is laid out as a hypercare-exit sign-off sheet.

{{% alert type="tip" title="Download the workfile" %}}
{{< download href="templates/engagement/definition-of-done.docx" label="definition-of-done.docx" >}}
{{% /alert %}}

## When to use this

At hypercare exit. Every item must be **green** before the engagement is closed and the
customer team takes over day-2 operations.

---

## Inputs

- All [Module A](/docs/module-a/1-1-cloud-ai-adoption-business-strategy) and [Module B](/docs/module-b/1-1-certification) controls have evidence
- All [reference architecture](/docs/engagement/reference-architectures) design areas addressed in the HLD
- Customer SLOs defined and instrumented

---

## Definition of Done — checklist

### Cluster & platform

- [ ] AKS cluster deployed via IaC (Bicep / Terraform / ALZ Accelerator)
- [ ] System + user node pools split; multi-AZ
- [ ] Cluster Autoscaler **or** Karpenter / node autoprovisioning configured
- [ ] Cluster baseline reproducible from IaC repo (verified by destroy + redeploy in non-prod)
- [ ] AKS supported version + node-image upgrade cadence documented

### Identity & RBAC

- [ ] Entra ID integration enabled
- [ ] Entra groups mapped to namespace-level RBAC
- [ ] Workload Identity enabled and used by ≥1 production workload
- [ ] Cluster admin access via Entra PIM JIT

### Networking

- [ ] Private cluster (or public with documented justification)
- [ ] Hub-spoke / vWAN topology in place
- [ ] Egress through Azure Firewall with FQDN allow-list
- [ ] Ingress (App Gateway for Containers / NGINX / Istio) with TLS
- [ ] NetworkPolicy applied per namespace

### Security

- [ ] Defender for Containers enabled (CWPP + posture)
- [ ] Defender Secure Score ≥ agreed target
- [ ] Azure Policy for AKS initiative assigned at management-group or subscription scope
- [ ] Deployment Safeguards enabled
- [ ] Image signing (Notation / Notary v2) + SBOM (Syft / Trivy) in CI
- [ ] Admission control blocks unsigned / unscanned images in production
- [ ] Secrets in Azure Key Vault via CSI driver

### Observability

- [ ] Container Insights enabled
- [ ] Managed Prometheus + Managed Grafana provisioned
- [ ] Log Analytics ingestion within budget
- [ ] Action groups configured for Sev1 + Sev2 alerts
- [ ] SLO definitions + burn-rate alerts in place

### GitOps & application lifecycle

- [ ] Flux v2 (AKS extension) or Argo CD reconciling cluster + apps
- [ ] App-of-apps pattern in place
- [ ] PR-based promotion model documented
- [ ] First workload migrated / deployed in production

### Resilience

- [ ] Pod Disruption Budgets for all production workloads
- [ ] Liveness / readiness / startup probes for all production workloads
- [ ] Backup for AKS (or Velero) configured + verified by restore drill
- [ ] DR drill executed against documented RTO / RPO

### Customer team

- [ ] Customer platform team trained (CKA target documented + on path)
- [ ] On-call rota in place
- [ ] Runbooks (cluster lifecycle, node image, blue/green, secret rotation, DR drill) executed at least once by the customer team in shadow

### Hypercare exit

- [ ] 30/60/90-day hypercare plan completed
- [ ] No open Sev1 incidents
- [ ] Customer sign-off (B.5.1) collected
- [ ] Final report + as-built delivered

---

## Output

- Signed Definition of Done sheet (PDF)
- Final report referenced from the [hypercare plan](/docs/engagement/deliverables/hypercare-plan-template)
- Triggers feedback loop to [innersource](/docs/innersource/contributing) lessons learned

---

## Reuse & contribute back

When a recurring DoD item is missed at hypercare exit (or surfaces in customer support
post-engagement), open a [lesson-learned issue](/docs) and propose an addition.

