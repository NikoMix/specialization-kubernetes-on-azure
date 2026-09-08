+++
title = "Offering One-Pager — AKS Platform Foundation"
linkTitle = "Offering One-Pager"
description = "Customer-facing offering one-pager for the productised AKS Platform Foundation engagement, 8–16 weeks, kickoff to first prod workload + hypercare."
weight = 10
toc = true
+++

The downloadable deck below is the starting point — clone it and rebrand for the customer.

{{% alert type="tip" title="Download the workfile" %}}
{{< download href="templates/engagement/offering-one-pager.pptx" label="offering-one-pager.pptx" >}}
{{% /alert %}}

## When to use this

Use this one-pager in the **sales / qualification** stage with a prospective customer. Drop the partner logo and customer logo, tweak the engagement length to match the qualification questionnaire output, and send.

---

## Inputs

- Customer Solutions Partner & ACR baseline (PDM check)
- Filled-out [Qualification Questionnaire](/docs/engagement/qualification-questionnaire)
- Target workload class (stateless web / stateful / batch / AI inference)
- Regulatory posture
- Existing IaC / GitOps maturity

---

## The offering

**AKS Platform Foundation** — a productised engagement that takes a customer from
"we want to run on Kubernetes" to **production-ready AKS landing zone + GitOps + first
workload migrated** with platform team trained, in **8–16 weeks**.

### Outcomes (signed off at hypercare exit)

- Azure landing zone aligned to CAF + ALZ Accelerator
- AKS cluster (baseline or secure baseline) deployed via Bicep / Terraform AVM
- GitOps with Flux v2 (AKS extension) reconciling cluster + apps
- Defender for Containers + Azure Policy for AKS + Workload Identity baseline
- Container Insights + Managed Prometheus + Managed Grafana
- First production workload migrated or deployed
- Cluster lifecycle runbooks (upgrade, blue/green, backup, rotation)
- Platform team trained (CKA target) + hypercare with on-call shadow

### Engagement structure (8–16 weeks)

| Phase | Weeks | Outputs |
|---|---|---|
| Discovery | 1–2 | Qualification, [Discovery Workshop](/docs/engagement/discovery-workshop) outputs, [WAF assessment](/docs/engagement/waf-assessment) baseline |
| Design | 2–3 | HLD + LLD per [templates](/docs/engagement/deliverables/hld-template), [reference architecture](/docs/engagement/reference-architectures) choice |
| Build | 3–6 | Landing zone, AKS cluster, GitOps, observability, security baseline, IaC repo |
| Pilot | 1–2 | First workload migration or deployment; functional + performance + chaos tests |
| Go-live + hypercare | 2–3 | Cutover, 30/60/90-day hypercare per [template](/docs/engagement/deliverables/hypercare-plan-template), KT + sign-off |

### RACI (default — customise per engagement)

| Activity | Partner | Customer |
|---|---|---|
| Landing zone design + IaC | Responsible | Consulted / Accountable |
| AKS cluster build | Responsible | Informed |
| Workload migration | Responsible | Consulted |
| Platform team training | Responsible | Accountable |
| Production cutover | Consulted | Responsible / Accountable |
| Day-2 operations | Consulted | Responsible / Accountable |

### Pricing (placeholder — set per region / engagement type)

- Discovery (T&M, capped) — **&lt; $X**
- Design (fixed price) — **$X**
- Build + Pilot (fixed price + change-request bucket) — **$X**
- Hypercare (T&M, capped to 90 days) — **$X**

---

## Output

A 2-page customer-facing PDF with:

- Outcomes
- Engagement structure
- RACI
- Pricing range
- Partner case studies (≥1 per workload class)

---

## Reuse & contribute back

After every engagement, update the offering one-pager with the **actual** delivered
duration, **realised** outcomes, and any new workload class you successfully delivered.
Open a [template-improvement issue](/docs) if a new workload class warrants its own
one-pager.

