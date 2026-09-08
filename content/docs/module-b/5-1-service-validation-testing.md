+++
title = "B.5.1 – Service Validation and Testing"
linkTitle = "5.1 Service Validation and Testing"
description = "Evidence requirements for control B.5.1 – validation, testing, and customer sign-off on deployed AKS workloads for three unique customers."
weight = 60
toc = true
modules = ["Module B"]
+++

## What the Auditor Checks

The partner must validate the deployment, including:

- A process and approach to **testing and evaluating the performance** of all applications against customer expectations and Azure best practices
- A process and approach to **evaluating and improving architectural best practices** to remediate issues with migrated platforms or workloads that do not meet performance or cost expectations

**Typical questions:**

- What test types do you run, and at what thresholds?
- Where is the customer sign-off?
- How are issues fed back into the design?

---

## Required Evidence Checklist

Evidence for **3 unique customers** with Kubernetes on Azure projects completed in the last **12 months**. Projects may be the same or different from those evidenced in B.3.1 / B.4.1.

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | **Test plan** (functional, integration, performance, chaos) | PDF, Word, Excel | ⬜ |
| 2 | **Test results** with pass/fail per scenario | PDF, Excel | ⬜ |
| 3 | **Performance evaluation** against agreed SLO targets | PDF, Excel | ⬜ |
| 4 | **Remediation log** for failed scenarios + re-test evidence | PDF, Excel | ⬜ |
| 5 | **Customer sign-off** confirming the solution met expectations | Signed PDF, signed email | ⬜ |

{{% alert type="warning" %}}
  The **customer sign-off** is the gating evidence. A test report with no sign-off will
  not pass this control. Get the sign-off as part of the hypercare exit, not after the
  fact.
{{% /alert %}}

---

## Evidence Guidance

### Test plan

Per workload, cover:

- **Functional** — happy-path API smoke + critical journeys
- **Integration** — upstream / downstream services
- **Performance** — load test at expected peak + 1.5x peak; capture p50 / p95 / p99 latency, RPS, error rate, node + pod utilisation
- **Resilience / chaos** — node drain, AZ failure simulation, pod kill, control-plane upgrade (in non-prod)
- **Security** — image scan results, runtime alerts during load, Defender posture

Useful tools: **k6**, **Azure Load Testing**, **Locust**, **Litmus**, **Chaos Studio**, **Defender for Containers** during test runs.

### Test results

Always include:

- Date of test run
- Environment (cluster name, version, region)
- Pass/fail per scenario with SLO comparison
- Charts / dashboards (latency, RPS, error rate, resource use)

### Performance evaluation

Compare results to agreed SLOs. Where SLOs were missed, document:

- Root cause
- Remediation (rightsizing, HPA tuning, code change, autoscaling threshold)
- Re-test result

### Customer sign-off

Acceptable formats:

- Signed PDF acceptance certificate
- Signed go-live decision document
- Email from a named customer contact in a delivery / sponsor role explicitly confirming acceptance

Anonymise customer names but keep the signature verifiable on request.

---

## Evidence Status

| Customer | Test report | Sign-off | Owner | Due Date | Status | Notes |
|---|---|---|---|---|---|---|
| Customer A | | | | | ⬜ | |
| Customer B | | | | | ⬜ | |
| Customer C | | | | | ⬜ | |

---

## Common Gaps

| Gap | Remediation |
|---|---|
| Test plan exists, results don't | Re-run the tests; record results to PDF this time |
| Email confirmation but no explicit acceptance language | Reply asking for one-line confirmation: "We accept the solution as meeting our requirements" |
| No SLO comparison | Add even a simple "target vs actual" table |
| Sign-off only for 2 of 3 customers | Chase the third — without sign-off this control fails |

