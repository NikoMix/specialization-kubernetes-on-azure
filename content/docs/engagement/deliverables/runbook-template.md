+++
title = "Runbook Template — AKS cluster lifecycle"
linkTitle = "Runbook Template"
description = "Fill-in runbook template for AKS cluster lifecycle operations — upgrades, blue/green, secret rotation, DR drill."
weight = 30
toc = true
+++

Clone the Word template once per runbook in the catalogue below.

{{% alert type="tip" title="Download the workfile" %}}
{{< download href="templates/deliverables/runbook-template.docx" label="runbook-template.docx" >}}
{{% /alert %}}

## When to use this

Authored during **Build** phase; executed at least once by the customer team in shadow
during **Pilot / Hypercare**. Required as evidence for B.5.2.

---

## Inputs

- Signed [LLD](/docs/engagement/deliverables/lld-template)
- Cluster access (via Entra PIM JIT)
- IaC repo write access (for upgrade PRs)
- GitOps repo write access

---

## Runbook catalogue (each is a copy of the template below)

| # | Runbook | Trigger | Owner |
|---|---|---|---|
| RB-01 | Cordon / drain + node patch | Monthly maintenance window | Platform on-call |
| RB-02 | Node-image upgrade | Monthly (or AKS auto-channel) | Platform on-call |
| RB-03 | Control-plane upgrade | Quarterly (within AKS support window) | Platform lead |
| RB-04 | Blue/green cluster cutover | Major version skip / annual rebuild | Platform lead |
| RB-05 | Secret rotation | Per Key Vault policy | Platform on-call |
| RB-06 | Certificate renewal (ingress) | Per cert expiry | Platform on-call |
| RB-07 | etcd / Backup for AKS restore drill | Quarterly DR drill | Platform lead |
| RB-08 | Multi-region failover drill | Quarterly DR drill | Platform lead + app team |
| RB-09 | Defender finding triage | Per incident | SecOps + Platform |

---

## Runbook template

### Title

`RB-NN — Short imperative title`

### Purpose

What does this runbook achieve?

### Pre-conditions

- Permissions required (Entra group, PIM activation)
- Notifications / change-management ticket
- Required tooling versions
- Backup / safety nets in place

### Detection / trigger

When does this runbook run? (scheduled, alert-driven, manual)

### Procedure

Numbered, copy-pasteable. Each step has:

1. **Command** — exact CLI / kubectl / az command
2. **Expected output** — what success looks like
3. **Rollback** — what to do if this step fails

Example structure for **RB-02 Node-image upgrade**:

| # | Step | Command | Expected | Rollback |
|---|---|---|---|---|
| 1 | List node pools | `az aks nodepool list -g <rg> --cluster-name <c> -o table` | All pools `Succeeded` | — |
| 2 | Trigger node-image upgrade | `az aks nodepool upgrade -g <rg> --cluster-name <c> -n <pool> --node-image-only` | Operation accepted | Cancel via portal if needed |
| 3 | Monitor surge / drain | `kubectl get nodes -w` | Nodes cycle one at a time; pods reschedule | Cordon-only and investigate |
| 4 | Verify workload health | `kubectl get pods -A`, app SLO dashboard | Burn rate within bounds | Pause upgrade; open Sev2 |
| 5 | Confirm completion | `az aks nodepool show ...` shows new image version | — | — |

### Post-conditions

- Verification checklist
- Update change-management ticket
- Notify customer

### Evidence to capture

- Command output (paste into ticket)
- Dashboard screenshot
- Time-to-complete

### Sign-off

- Executor
- Reviewer
- Date

---

## Output

A folder of completed runbook executions (markdown or ticket links) — evidence for
B.5.2 ("post-deployment documentation — platform updates, triage").

---

## Reuse & contribute back

After each execution, open a PR with:

- Any command corrections
- New rollback steps that the live execution surfaced
- Time-to-complete updates

