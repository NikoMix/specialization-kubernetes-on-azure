#!/usr/bin/env bash
# create-issues.sh
#
# Creates one GitHub issue per requirement of the Kubernetes on Microsoft Azure
# Advanced Specialization audit checklist (V2.5.1):
#
#   1 pre-qualification gate
#   7 Module A controls  (A.1.1 – A.3.3)
#   7 Module B controls  (B.1.1 – B.5.2)
#
# Each issue carries the same evidence checklist as its documentation page, so
# the doc and the issue stay a single source of truth in two forms. When you
# change an evidence item in content/docs/**, change it here too.
#
# Idempotent: an issue whose title already exists in this cycle (open or closed)
# is skipped, so the workflow can be re-run safely.
#
# Environment variables expected:
#   GH_TOKEN     - GitHub token with issues:write permission
#   CYCLE_LABEL  - e.g. "audit-2026"
#   MILESTONE    - milestone title (e.g. "Audit 2026")
#   REPO         - owner/repo
#   SITE_URL     - published documentation base URL, no trailing slash (optional)

set -euo pipefail

: "${GH_TOKEN:?GH_TOKEN is required}"
: "${CYCLE_LABEL:?CYCLE_LABEL is required}"
: "${MILESTONE:?MILESTONE is required}"
: "${REPO:?REPO is required}"
SITE_URL="${SITE_URL:-}"

created=0
skipped=0

# doc <page-path> -> a "Guide" line pointing at the published page and the source.
doc() {
  local path="$1"
  if [ -n "$SITE_URL" ]; then
    printf '📖 **Guide:** [%s](%s/docs/%s/) · source: `content/docs/%s.md`' \
      "$path" "$SITE_URL" "$path" "$path"
  else
    printf '📖 **Guide:** `content/docs/%s.md`' "$path"
  fi
}

# link <page-path> <label> -> a Markdown link to a published page, or a source path.
link() {
  local path="$1" label="$2"
  if [ -n "$SITE_URL" ]; then
    printf '[%s](%s/docs/%s/)' "$label" "$SITE_URL" "$path"
  else
    printf '`content/docs/%s.md`' "$path"
  fi
}

create_issue() {
  local title="$1"
  local labels="$2"
  local body="$3"

  local existing
  existing=$(gh issue list \
    --repo "$REPO" \
    --state all \
    --label "$CYCLE_LABEL" \
    --limit 200 \
    --json title \
    --jq "[.[] | select(.title == \"$title\")] | length")

  if [ "${existing:-0}" -gt 0 ]; then
    echo "⏭  Skipping (exists): $title"
    skipped=$((skipped + 1))
    return
  fi

  gh issue create \
    --repo "$REPO" \
    --title "$title" \
    --label "$labels" \
    --milestone "$MILESTONE" \
    --body "$body" >/dev/null

  echo "✅ Created: $title"
  created=$((created + 1))
}

# ─── Pre-Qualification Gate ───────────────────────────────────────────────────

create_issue \
  "🎯 Pre-Qualification Gate" \
  "pre-qualification,$CYCLE_LABEL" \
  "## Pre-Qualification Gate

Confirm all pre-qualification requirements are met **before** requesting the audit from Partner Center.

$(doc requirements)

---

### 1 – Solutions Partner Designation

- [ ] Active **Solutions Partner for Digital & App Innovation (Azure)** OR **Solutions Partner for Data & AI (Azure)**
- [ ] Screenshot of active designation exported from Partner Center → Overview → Membership

### 2 – Kubernetes certifications (B.1.1)

- [ ] **At least 2 full-time employees** hold one of: CKA, CKAD, Red Hat OpenShift Developer, Red Hat OpenShift Administrator
- [ ] Transcripts collected from Linux Foundation / Red Hat
- [ ] Certifications are **valid at the audit date** (CKA / CKAD expire after 2 years)
- [ ] Employment confirmation (HR letter or contract summary) collected for each

### 3 – Reference customers

- [ ] At least **3 unique customers** with Kubernetes on Azure deployments completed in the last 12 months identified
- [ ] At least **2 unique customers** with Module A (cloud foundation) engagements completed in the last 12 months identified (can overlap with above)
- [ ] Customers have confirmed they can be referenced (anonymised acceptable in evidence)

### 4 – Module A waiver (optional)

- [ ] Pass result for another Azure specialization Module A+B audit within 2 years, **OR**
- [ ] Pass result for Azure Expert MSP V1.9+ Module 3.A within the last year
- [ ] Waiver eligibility confirmed with \`azureAS@microsoft.com\` if in doubt

### 5 – Audit request

- [ ] All issues in this milestone are closed ✅
- [ ] Evidence package structured and indexed
- [ ] Audit requested via **Partner Center → Benefits → Advanced Specializations**
- [ ] Kickoff call with the auditor (ISSI) scheduled

---

**Close this issue** once the audit has been successfully passed."

# ─── Module A ─────────────────────────────────────────────────────────────────

create_issue "A.1.1 — Cloud & AI Adoption Business Strategy" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months).

- [ ] FinOps Review **(required)** completed and exported
- [ ] CASE — Cloud Adoption Strategy Evaluator assessment completed
- [ ] Report / presentation / documented plan capturing strategic inputs and decisions
- [ ] Personalised recommendations for cloud business value documented

$(doc module-a/1-1-cloud-ai-adoption-business-strategy)"

create_issue "A.1.2 — Cloud & AI Adoption Plan" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months). At least 2 of these per customer:

- [ ] Cost management report **with pricing-calculator output** (required)
- [ ] DevOps Capability Assessment report (required)

$(doc module-a/1-2-cloud-ai-adoption-plan)"

create_issue "A.2.1 — Security & Governance Tooling" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months).

- [ ] Security baseline established via Microsoft Defender for Cloud (or 3P)
- [ ] Cloud Adoption Security Review assessment completed
- [ ] Governance tooling demonstration exported

$(doc module-a/2-1-security-governance-tooling)"

create_issue "A.2.2 — Well-Architected Workloads" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months).

- [ ] Reference architecture alignment from the Azure Architecture Center
- [ ] Well-Architected Review export (**before** deployment for this control)

Pick the architecture from the catalogue: $(link engagement/reference-architectures 'Reference Architectures')

$(doc module-a/2-2-well-architected-workloads)"

create_issue "A.3.1 — Repeatable Deployment (ALZ)" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers**.

- [ ] ALZ design covering Identity + Networking + Resource Organization
- [ ] Deployed via Bicep, Terraform, ARM **OR** Azure Landing Zone Accelerator
- [ ] Azure Landing Zone Review assessment with multi-region / multi-zone redundancy policy

$(doc module-a/3-1-repeatable-deployment)"

create_issue "A.3.2 — Plan for Skilling" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months).

- [ ] Skilling plan covering IT Admin, Governance, Operations, Security roles
- [ ] KT resources (Microsoft Learn paths, certifications, etc.) listed

$(doc module-a/3-2-plan-for-skilling)"

create_issue "A.3.3 — Operations Management Tooling" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months).

- [ ] Documented deployment of Azure Monitor / Automation / Backup-Site Recovery (≥1)
- [ ] Automated security & compliance checks (GitHub Actions / Azure DevOps / 3P)
- [ ] One sanitized artifact (security scan, monitoring dashboard, audit-ready YAML, SBOM, or Azure Policy snapshot)
- [ ] Azure Advisor Reliability Review export

$(doc module-a/3-3-operations-management-tooling)"

# ─── Module B ─────────────────────────────────────────────────────────────────
#
# Module B cannot be waived and is where most partners lose audit time, so every
# control below carries its full evidence checklist rather than a summary. B.3.1
# is broken out into the fourteen AKS landing-zone design areas the auditor
# works through one at a time.

create_issue "B.1.1 — Certification (CKA / CKAD / OpenShift)" "module-b,$CYCLE_LABEL" \
  "**2 full-time employees** must each hold at least one qualifying certification.

### Required evidence

- [ ] Verified certification from **The Linux Foundation** (CKA / CKAD) — URL or PDF
- [ ] Verified certification from **Red Hat** (OpenShift Developer / Administrator) — URL or PDF
- [ ] Evidence each holder is a **current full-time employee** (HR letter, contract summary, payslip stub)
- [ ] Certification mapping table filled in (name, role, cert, issuer, issue date, expiry, verification link)
- [ ] Every certification is **valid at the audit date**

### Watch-outs

- [ ] Verification link is publicly resolvable (Credly / Linux Foundation profile set to public)
- [ ] No qualifying holder is a contractor
- [ ] A third holder is on the bench as attrition cover

$(doc module-b/1-1-certification)"

create_issue "B.2.1 — Workload Assessment" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 unique customers** (last 12 months); **2 artifacts each**.

The assessment must show (a) dependency mapping upstream of the resources being modernised and (b) remediation steps for the migration.

### Artifacts — pick 2 per customer

- [ ] Output from **Azure Migrate**
- [ ] Output from **Movere**
- [ ] Output from a third-party tool (Cloudamize, Lakeside, RISC Networks)
- [ ] Assessment checklist
- [ ] Assessment template
- [ ] Questionnaire
- [ ] Project plan
- [ ] Dependency map (upstream / downstream architecture diagram)

### The dependency map must cover

- [ ] Upstream services (APIs, DBs, file shares, identity providers, message brokers, observability)
- [ ] Downstream consumers
- [ ] Data flows (sync vs async, payload size, peak throughput)
- [ ] Network requirements (private endpoints, ExpressRoute, hybrid DNS)
- [ ] State requirements (stateless / PVC / external DB)
- [ ] Secrets and config requirements (Key Vault, app settings, certificates)

> Greenfield-only partners may substitute the Well-Architected Review (B.3.2) — **state the substitution explicitly** in the evidence index.

$(doc module-b/2-1-workload-assessment)"

create_issue "B.3.1 — Solution Design" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 unique customers** (last 12 months); **2 artifacts each**. This is the control that costs partners the most audit time.

### Artifacts — pick 2 per customer

- [ ] Design document
- [ ] Project plan
- [ ] Functional specifications
- [ ] Architectural diagram
- [ ] Automated tooling reports (WAR export, Defender posture, Policy compliance)
- [ ] Physical and logical diagrams

### Primary areas

- [ ] **Application landscape** — current infrastructure (greenfield / brownfield), logical architecture, migration requirements, web-app specifics
- [ ] **Performance benchmarks** — performance requirements, data transfer requirements, rightsizing and resizing recommendations
- [ ] **DevOps** — source repository, coding language, redesign vs backward compatibility, code deployment process

### AKS landing-zone design areas — all fourteen

- [ ] 1. Identity & Access Management / RBAC — Entra ID integration, Entra group → namespace RBAC, Azure RBAC for Kubernetes, Workload Identity for pods
- [ ] 2. Network architecture — hub-spoke / vWAN separation for performance and security, private cluster, Private Link for the control plane, Private DNS
- [ ] 3. Security products — Defender for Containers (CWPP + posture), Azure Policy for AKS, Deployment Safeguards, admission control, runtime threat detection
- [ ] 4. Governance tooling — cost optimisation with budgets and alerts
- [ ] 5. Backup and recovery for data retention — Backup for AKS or Velero; schedule, retention, cross-region copy
- [ ] 6. Regulatory compliance — GDPR / HIPAA / PCI / FedRAMP mapped to Azure Policy initiatives, multiple datacenter regions where required
- [ ] 7. Cluster RBAC using Microsoft Entra ID identities — groups → ClusterRoleBindings, JIT access via PIM
- [ ] 8. Continuous image vulnerability scanning — Defender for Containers, Azure Container Registry, Notation / Notary v2 signing, SBOM
- [ ] 9. Pod resource request limits; namespaces for isolation with ResourceQuota / LimitRange / NetworkPolicy per namespace
- [ ] 10. Application & cluster monitoring with alerting — Container Insights, Managed Prometheus, Log Analytics, action groups
- [ ] 11. Liveness & readiness probes for every workload (startupProbe for slow starters)
- [ ] 12. Visualisation considerations — Managed Grafana / dashboards
- [ ] 13. Workload management — Helm vs Kustomize, Flux v2 (AKS extension) or Argo CD, app-of-apps
- [ ] 14. Secrets in a proper secret store — Azure Key Vault provider for the Secrets Store CSI Driver, bound to Workload Identity

### Required design documents

- [ ] **Cluster design document** — VM sizes for system + user node pools per app resource requirements; logical and physical isolation; availability-zone spread
- [ ] **Network design document** — networking plug-in choice (Azure CNI overlay / Cilium) with rationale, IPAM, ingress controller choice matched to SLOs, WAF for exposed apps (Azure Application Gateway), egress control (Azure Firewall), service-mesh decision

### Deviations

- [ ] Every skipped design area has a **customer-signed deviation memo** stating the requirement, the deviation and the acceptance

Start from the matching $(link engagement/reference-architectures 'reference architecture') and the $(link engagement/deliverables/hld-template 'HLD template').

$(doc module-b/3-1-solution-design)"

create_issue "B.3.2 — Azure Well-Architected Review of Workloads" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 distinct workloads / applications** (last 12 months); **2 pillars exported per customer**. The review may be run before, during or after deployment.

### Required evidence

- [ ] Well-Architected Review export indicating the customer name (anonymised acceptable) — 3 customers
- [ ] **Two pillars** exported per customer
- [ ] Pillar selection rationale documented per customer
- [ ] Top 3 recommendations per pillar captured with backlog / ticket ID, owner and due date

### Recommended pillar pairs for AKS

- [ ] Reliability + Security — baseline and regulated engagements
- [ ] Reliability + Operational Excellence — GitOps-heavy engagements

### Watch-outs

- [ ] Three **distinct** workloads (auditors check uniqueness)
- [ ] Recommendations are shown to have been actioned, not merely scored

$(doc module-b/3-2-azure-well-architected-review)"

create_issue "B.4.1 — Delivery" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 unique customers** (last 12 months) delivered on **AKS or Azure Red Hat OpenShift**. **At least 2 of the following per customer**:

- [ ] Signed Statements of Work (SOWs)
- [ ] Solution design documents for all projects
- [ ] Project plan and migration / deployment sequence
- [ ] Architecture diagrams
- [ ] As-built documentation

> The design documents and architecture diagrams produced for B.3.1 usually satisfy two of these line items. Add the SOW and the as-built as the delivery-side proof points.

$(doc module-b/4-1-delivery)"

create_issue "B.5.1 — Service Validation and Testing" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 unique customers** (last 12 months). Projects may be the same as or different from those used for B.3.1 / B.4.1.

- [ ] Test plan (functional, integration, performance, chaos)
- [ ] Test results with pass/fail per scenario
- [ ] Performance evaluation against agreed SLO targets
- [ ] Remediation log for failed scenarios, with re-test evidence
- [ ] **Customer sign-off** confirming the solution met expectations

> ⚠️ The **customer sign-off is the gating evidence**. A test report without sign-off does not pass this control. Collect it as part of the hypercare exit, not afterwards.

$(doc module-b/5-1-service-validation-testing)"

create_issue "B.5.2 — Post-deployment Documentation" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 unique customers** (last 12 months).

- [ ] CI/CD lifecycle documentation (build → test → scan → sign → deploy via GitOps)
- [ ] SLO / SLA tracking process
- [ ] Triage runbook for production incidents
- [ ] Platform-currency process (AKS version upgrades, node image, add-on updates, security patches)
- [ ] Growth-planning process (capacity, cost forecast, scale-out triggers)

The $(link engagement/deliverables/runbook-template 'runbook template') and $(link engagement/deliverables/hypercare-plan-template 'hypercare plan template') cover items 3 and 4; the $(link engagement/deliverables/hld-template 'HLD template') covers items 1 and 5.

$(doc module-b/5-2-post-deployment-documentation)"

echo
echo "Done: $created issue(s) created, $skipped skipped as already present."
