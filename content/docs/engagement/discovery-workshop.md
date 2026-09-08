+++
title = "Discovery Workshop Kit"
linkTitle = "Discovery Workshop"
description = "3-day discovery workshop agenda for a Kubernetes on Azure engagement — current state, target state, roadmap."
weight = 30
toc = true
+++

Two downloadables back this workshop — the facilitator deck and the workbook that
captures inventories, decisions, RACI, and skilling plan.

{{% alert type="tip" title="Download the workfiles" %}}
{{< download href="templates/engagement/discovery-workshop-deck.pptx" label="discovery-workshop-deck.pptx" >}}<br>
{{< download href="templates/engagement/discovery-workshop-workbook.xlsx" label="discovery-workshop-workbook.xlsx" >}}
{{% /alert %}}

## When to use this

Run after the [qualification questionnaire](/docs/engagement/qualification-questionnaire) is signed
off and the SOW for discovery is in place. Output feeds the HLD and the WAF assessment.

---

## Inputs

- Completed qualification questionnaire
- Customer platform team and 1–2 application teams available for the workshop
- Read access to existing Azure subscription, repos, and observability stack

---

## Agenda — 3 days

### Day 1 — Current state

| Time | Topic |
|---|---|
| AM | Welcome, objectives, RACI for the workshop |
| AM | Workload inventory walkthrough — pull from CMDB / Azure Migrate / manual list |
| AM | Existing landing zone walkthrough (subscriptions, networking, identity, governance) |
| PM | Existing CI/CD + registry + GitOps assessment |
| PM | Existing observability + security tooling assessment |
| PM | Day 1 wrap — gaps shortlist |

### Day 2 — Target state

| Time | Topic |
|---|---|
| AM | Reference-architecture walkthrough — present the recommended option from [the catalogue](/docs/engagement/reference-architectures) |
| AM | Cluster topology decision (single / multiple, AZ + region) |
| AM | Network topology decision (private cluster, ingress, egress, mesh) |
| PM | Identity + RBAC + Workload Identity model |
| PM | Security baseline — Defender for Containers, Azure Policy, image signing, SBOM |
| PM | GitOps repo structure (apps / infra / config) |
| PM | Observability stack |
| PM | Day 2 wrap — open decisions list |

### Day 3 — Roadmap & RACI

| Time | Topic |
|---|---|
| AM | Resolve open decisions from Day 2 |
| AM | Cluster lifecycle decisions (upgrade strategy, backup, DR drill cadence) |
| PM | Customer-team skilling plan (CKA / CKAD / AZ-104 target) |
| PM | RACI for build, cutover, day-2 |
| PM | High-level timeline & dependencies |
| PM | Workshop wrap — next steps |

---

## Output

- **Decision log** — every decision made, with owner and date
- **Open items log** — anything deferred, with target close date
- **Recommended reference architecture** (per [catalogue](/docs/engagement/reference-architectures))
- **Draft HLD outline** — pre-populated from decisions
- **Skilling plan** — feeds Module A control [A.3.2](/docs/module-a/3-2-plan-for-skilling)
- **Engagement backlog** — feeds the [WAF assessment](/docs/engagement/waf-assessment)

---

## Reuse & contribute back

If a workshop topic consistently runs over or under time, adjust the agenda and submit
a PR. Add new topics if customer types surface gaps (e.g., FinOps allocation, AI
inference autoscaling, sovereign cloud).

