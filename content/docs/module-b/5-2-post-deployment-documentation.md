+++
title = "B.5.2 – Post-deployment Documentation"
linkTitle = "5.2 Post-deployment Documentation"
description = "Evidence requirements for control B.5.2 – post-deployment documentation covering CI/CD lifecycle and ongoing operations for three unique customers."
weight = 70
toc = true
modules = ["Module B"]
+++

## What the Auditor Checks

The partner must provide **post-deployment documentation** showing that customers are successfully using the new service in Azure.

Documentation must include:

1. The **software release lifecycle process** (CI/CD)
2. **Post-deployment operations** guidelines to:
   - Keep up to date with SLA / SLO requirements
   - Troubleshoot and triage issues
   - Stay current with the latest platform features and security updates
   - Plan for future growth

**Typical questions:**

- Where is the customer's CI/CD documented end-to-end?
- How does the customer triage a Sev1?
- What is the upgrade cadence and who owns it?

---

## Required Evidence Checklist

Evidence for **3 unique customers** with Kubernetes on Azure projects completed in the last **12 months**.

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | **CI/CD lifecycle documentation** (build → test → scan → sign → deploy via GitOps) | PDF, Word, Markdown | ⬜ |
| 2 | **SLO / SLA tracking** process | PDF, Excel | ⬜ |
| 3 | **Triage runbook** for production incidents | PDF, Word | ⬜ |
| 4 | **Platform-currency** process (AKS version upgrades, node image, add-on updates, security patches) | PDF, Word | ⬜ |
| 5 | **Growth-planning** process (capacity, cost forecast, scale-out triggers) | PDF, Excel | ⬜ |

{{% alert type="tip" %}}
  The [runbook template](/docs/engagement/deliverables/runbook-template) and
  [hypercare plan template](/docs/engagement/deliverables/hypercare-plan-template)
  are designed to satisfy items 3 and 4 in this control. The
  [HLD template](/docs/engagement/deliverables/hld-template) covers items 1 and 5.
{{% /alert %}}

---

## Evidence Guidance

### CI/CD lifecycle

End-to-end document covering:

- Source: branch model, PR review, signing of commits
- Build: container image build (multi-stage, distroless / Mariner), versioning scheme
- Scan: SAST (CodeQL), secret scan, image scan (Defender / Trivy), Notation signature
- Push: to Azure Container Registry with content trust enabled
- Deploy: GitOps via Flux v2 (AKS extension) or Argo CD, app-of-apps pattern
- Promote: dev → test → prod with policy gates

### SLO / SLA tracking

- Define SLIs (availability, latency, error rate)
- Set SLOs (e.g. 99.9% availability, p95 < 300ms)
- Burn-rate alerts on the error budget
- Quarterly SLO review with the customer

### Triage runbook

For each Sev1 / Sev2 class:

- Detection (alert source, on-call channel)
- Initial diagnosis (Container Insights queries, kubectl checks)
- Containment (scale-out, traffic shift, rollback)
- Eradication / recovery
- Communication template
- Post-incident review template

### Platform-currency process

- AKS supported-version policy and quarterly upgrade window
- Node-image upgrade cadence (monthly recommended)
- Add-on updates (Workload Identity, Defender, Container Insights)
- Kubernetes manifest API-version migration plan
- Microsoft Defender for Containers remediation cadence

### Growth-planning process

- Capacity review cadence (monthly / quarterly)
- Cost forecast (Azure Cost Management + custom dashboards)
- Scale-out triggers (cluster utilisation thresholds, project pipeline)
- Multi-region readiness criteria

---

## Evidence Status

| Customer | Owner | Due Date | Status | Notes |
|---|---|---|---|---|
| Customer A | | | ⬜ | |
| Customer B | | | ⬜ | |
| Customer C | | | ⬜ | |

---

## Common Gaps

| Gap | Remediation |
|---|---|
| CI/CD documented at high level but no per-stage detail | Add a one-page-per-stage breakdown |
| No SLO definition (only SLA) | Define SLIs + SLOs with the customer; even rough numbers count |
| Triage runbook exists for only 1 incident class | Add Sev1 + Sev2 + cluster-level runbooks |
| Platform-currency = "we keep it up to date" with no cadence | Document the actual cadence and who owns the upgrade |

