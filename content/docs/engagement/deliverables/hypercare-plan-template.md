+++
title = "Hypercare Plan Template"
description = "30/60/90-day hypercare plan template — on-call, SLO tracking, alert tuning, postmortem cadence, exit criteria."
weight = 50
toc = true
+++

The Word version is structured for the 30/60/90 split with sign-off lines.

{{% alert type="tip" title="Download the workfile" %}}
{{< download href="templates/deliverables/hypercare-plan-template.docx" label="hypercare-plan-template.docx" >}}
{{% /alert %}}

## When to use this

From production go-live through hypercare exit (typically 30 / 60 / 90 days). The
hypercare plan governs partner-side support during the customer team's first months
operating the platform.

---

## Inputs

- Signed [HLD](/docs/engagement/deliverables/hld-template) + [LLD](/docs/engagement/deliverables/lld-template)
- Completed [KT plan](/docs/engagement/deliverables/kt-plan-template)
- [Runbook catalogue](/docs/engagement/deliverables/runbook-template)
- Customer SLO definitions

---

## Template

### 1. Hypercare scope

- In-scope clusters, environments, workloads
- In-scope incident severities (typically Sev1 + Sev2 only)
- Out-of-scope (e.g., new feature work, capacity expansion)

### 2. Support model

| Phase | Days | Partner role | Customer role | Response SLA |
|---|---|---|---|---|
| Intensive | 0–30 | Embedded on-call shadow + drive | Embedded on-call learning | Sev1: 15min ; Sev2: 1h |
| Standard | 31–60 | On-call backstop | Primary on-call | Sev1: 30min ; Sev2: 2h |
| Exit | 61–90 | Office hours + escalation only | Sole on-call | Sev1: 1h ; Sev2: 4h |

### 3. On-call rota

| Week | Partner primary | Partner backup | Customer primary | Customer backup |
|---|---|---|---|---|
| | | | | |

### 4. SLO tracking

| Workload | SLI | Objective | Window | Burn-rate alert |
|---|---|---|---|---|
| | | | | |

Weekly SLO review meeting — owner, attendees, cadence.

### 5. Alert tuning

- Baseline alert list pulled from LLD section 9
- Tuning log (table — alert, action, date, before/after fire rate)
- Goal: &lt; 5 actionable Sev2 alerts per week per cluster by day 60

### 6. Incident handling

- Ticketing system + integration (ServiceNow / Jira / GitHub Issues)
- Sev1 bridge protocol
- Comms templates (customer, internal, external)
- Postmortem template (use [the runbook template](/docs/engagement/deliverables/runbook-template) as a starting point)
- Postmortem review cadence (weekly during intensive, biweekly after)

### 7. Change management

- IaC change PR review SLA
- GitOps reconciliation incident protocol
- AKS / node-image upgrade window
- Deployment Safeguards enforcement transition (Warning → Enforcement) timeline

### 8. Periodic activities

| Activity | Cadence | Owner |
|---|---|---|
| Defender Secure Score review | Weekly | SecOps |
| Azure Advisor Reliability Review | Biweekly | Platform lead |
| Cost review (Karpenter + Savings) | Monthly | FinOps |
| DR drill | At day 60 + day 90 | Platform lead |
| Container Insights cost review | Monthly | Platform on-call |

### 9. Hypercare exit criteria

- [ ] All [Definition of Done](/docs/engagement/definition-of-done) items green
- [ ] No open Sev1 incidents
- [ ] Customer on-call team has executed all runbooks at least once in **solo** mode (per [KT plan](/docs/engagement/deliverables/kt-plan-template))
- [ ] DR drill executed with documented RTO / RPO met
- [ ] Alert noise ≤ target (set in section 5)
- [ ] Customer signs B.5.1 acceptance
- [ ] Final report + as-built delivered + lessons learned harvested

### 10. Final report contents

- Summary of incidents + postmortems
- SLO performance over hypercare
- Outstanding risks + recommendations
- Engagement retrospective with customer (NPS-style)

---

## Output

- Signed hypercare exit document — evidence for B.5.1 (customer sign-off) and B.5.2
- Postmortem repository (links)
- Lessons learned issues filed in this repo (see [innersource](/docs/innersource/contributing))

---

## Reuse & contribute back

Every hypercare exit produces lessons. Harvest at least three things back into this
repo:

1. New runbook (or runbook update)
2. New WAF question (or scoring criteria)
3. New control gap / template improvement

