+++
title = "Knowledge Transfer (KT) Plan Template"
linkTitle = "KT Plan Template"
description = "KT plan template — shadow / reverse-shadow / solo model for the customer platform team, per-runbook sign-off."
weight = 40
toc = true
+++

The Word tracker carries the runbook KT matrix plus the conceptual topic table.

{{% alert type="tip" title="Download the workfile" %}}
{{< download href="templates/deliverables/kt-plan-template.docx" label="kt-plan-template.docx" >}}
{{% /alert %}}

## When to use this

From the start of **Pilot** through **Hypercare**. KT is not a one-day event — it runs
in parallel with build + pilot work.

---

## Inputs

- Customer platform team roster (with role + Kubernetes experience baseline)
- [Runbook catalogue](/docs/engagement/deliverables/runbook-template)
- HLD + LLD
- IaC + GitOps repos

---

## Model — shadow / reverse-shadow / solo

| Stage | Who drives | Who observes | Sign-off |
|---|---|---|---|
| **Shadow** | Partner | Customer | Customer acknowledges they observed |
| **Reverse-shadow** | Customer | Partner | Partner signs off — customer executed correctly |
| **Solo** | Customer | (no one) | Customer self-signs after first independent execution |

Each runbook progresses through all three stages.

---

## Template — KT tracker

| Topic | Stage | Date | Driver | Observer | Notes | Sign-off |
|---|---|---|---|---|---|---|
| RB-01 cordon/drain | Shadow | | | | | |
| RB-01 cordon/drain | Reverse-shadow | | | | | |
| RB-01 cordon/drain | Solo | | | | | |
| RB-02 node-image upgrade | Shadow | | | | | |
| ... (one row per stage per runbook) | | | | | | |

### Conceptual topics (instructor-led — single session each)

| Topic | Date | Instructor | Attendees | Sign-off |
|---|---|---|---|---|
| AKS architecture overview | | | | |
| Networking (CNI, ingress, egress) | | | | |
| Identity (Entra, Workload Identity) | | | | |
| GitOps with Flux v2 | | | | |
| Defender for Containers + Azure Policy | | | | |
| Observability (Container Insights, Managed Prometheus / Grafana) | | | | |
| Cost optimisation (Karpenter, Spot, Savings Plans) | | | | |
| Incident response model | | | | |

### Certification path

| Engineer | Target cert (CKA / CKAD / CKS / AZ-104 / AZ-400) | Target date | Status |
|---|---|---|---|

---

## Output

A signed KT tracker (PDF or live document) — evidence for **A.3.2** (Plan for Skilling)
and **B.5.2** (Post-deployment documentation).

---

## Reuse & contribute back

After each engagement, harvest two things:

1. Topics that needed an extra session (add to "Conceptual topics" defaults)
2. Runbooks where reverse-shadow consistently failed first time (add explicit pitfalls
   to the runbook)

