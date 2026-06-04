#!/usr/bin/env bash
# create-issues.sh
# Creates all audit engagement issues for the Kubernetes on Microsoft Azure
# Advanced Specialization (V2.5.1). Skips any issue whose title already exists
# (open or closed) to avoid duplicates across re-runs.
#
# Environment variables expected:
#   GH_TOKEN     - GitHub token with issues:write permission
#   CYCLE_LABEL  - e.g. "audit-2026"
#   MILESTONE    - milestone title (e.g. "Audit 2026")
#   REPO         - owner/repo

set -euo pipefail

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
    return
  fi

  gh issue create \
    --repo "$REPO" \
    --title "$title" \
    --label "$labels" \
    --milestone "$MILESTONE" \
    --body "$body"

  echo "✅ Created: $title"
}

# ─── Pre-Qualification Gate ───────────────────────────────────────────────────

create_issue \
  "🎯 Pre-Qualification Gate" \
  "pre-qualification,$CYCLE_LABEL" \
  "## Pre-Qualification Gate

Confirm all pre-qualification requirements are met **before** requesting the audit from Partner Center.

📖 [Full requirements guide](../../src/content/docs/requirements.mdx)

---

### 1 – Solutions Partner Designation

- [ ] Active **Solutions Partner for Digital & App Innovation (Azure)** OR **Solutions Partner for Data & AI (Azure)**
- [ ] Screenshot of active designation exported from Partner Center → Overview → Membership

### 2 – Kubernetes certifications (B.1.1)

- [ ] **At least 2 full-time employees** hold one of: CKA, CKAD, Red Hat OpenShift Developer, Red Hat OpenShift Administrator
- [ ] Transcripts collected from Linux Foundation / Red Hat
- [ ] Employment confirmation (HR letter or contract summary) collected for each

### 3 – Reference customers

- [ ] At least **3 unique customers** with Kubernetes on Azure deployments completed in the last 12 months identified
- [ ] At least **2 unique customers** with Module A (cloud foundation) engagements completed in the last 12 months identified (can overlap with above)
- [ ] Customers have confirmed they can be referenced (anonymised acceptable in evidence)

### 4 – Audit Request

- [ ] All issues in this milestone are closed ✅
- [ ] Evidence package structured and indexed
- [ ] Audit requested via **Partner Center → Benefits → Advanced Specializations**
- [ ] Kickoff call with auditor scheduled

---

**Close this issue** once the audit has been successfully passed."

# ─── Module A ─────────────────────────────────────────────────────────────────

create_issue "A.1.1 — Cloud & AI Adoption Business Strategy" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months).

- [ ] FinOps Review **(required)** completed and exported
- [ ] CASE — Cloud Adoption Strategy Evaluator assessment completed
- [ ] Report / presentation / documented plan capturing strategic inputs and decisions
- [ ] Personalised recommendations for cloud business value documented

See \`src/content/docs/module-a/1-1-cloud-ai-adoption-business-strategy.mdx\`."

create_issue "A.1.2 — Cloud & AI Adoption Plan" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months). At least 2 of these per customer:

- [ ] Cost management report **with pricing-calculator output** (required)
- [ ] DevOps Capability Assessment report (required)

See \`src/content/docs/module-a/1-2-cloud-ai-adoption-plan.mdx\`."

create_issue "A.2.1 — Security & Governance Tooling" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months).

- [ ] Security baseline established via Microsoft Defender for Cloud (or 3P)
- [ ] Cloud Adoption Security Review assessment completed
- [ ] Governance tooling demonstration exported

See \`src/content/docs/module-a/2-1-security-governance-tooling.mdx\`."

create_issue "A.2.2 — Well-Architected Workloads" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months).

- [ ] Reference architecture alignment from Azure Architecture Center
- [ ] Well-Architected Review export (before deployment)

See \`src/content/docs/module-a/2-2-well-architected-workloads.mdx\`."

create_issue "A.3.1 — Repeatable Deployment (ALZ)" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers**.

- [ ] ALZ design covering Identity + Networking + Resource Organization
- [ ] Deployed via Bicep, Terraform, ARM **OR** Azure Landing Zone Accelerator
- [ ] Azure Landing Zone Review assessment with multi-region / multi-zone redundancy policy

See \`src/content/docs/module-a/3-1-repeatable-deployment.mdx\`."

create_issue "A.3.2 — Plan for Skilling" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months).

- [ ] Skilling plan covering IT Admin, Governance, Operations, Security roles
- [ ] KT resources (Microsoft Learn paths, certifications, etc.) listed

See \`src/content/docs/module-a/3-2-plan-for-skilling.mdx\`."

create_issue "A.3.3 — Operations Management Tooling" "module-a,$CYCLE_LABEL" \
  "Evidence for **2 unique customers** (last 12 months).

- [ ] Documented deployment of Azure Monitor / Automation / Backup-Site Recovery (≥1)
- [ ] Automated security & compliance checks (GitHub Actions / Azure DevOps / 3P)
- [ ] One sanitized artifact (security scan, monitoring dashboard, audit-ready YAML, SBOM, or Azure Policy snapshot)
- [ ] Azure Advisor Reliability Review export

See \`src/content/docs/module-a/3-3-operations-management-tooling.mdx\`."

# ─── Module B ─────────────────────────────────────────────────────────────────

create_issue "B.1.1 — Certification (CKA / CKAD / OpenShift)" "module-b,$CYCLE_LABEL" \
  "- [ ] **2 full-time employees** hold ≥1 of: CKA, CKAD, Red Hat OpenShift Developer, Red Hat OpenShift Administrator
- [ ] Transcripts (Linux Foundation / Red Hat) collected
- [ ] FTE evidence (HR letter / contract summary) collected

See \`src/content/docs/module-b/1-1-certification.mdx\`."

create_issue "B.2.1 — Workload Assessment" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 unique customers** (last 12 months); **2 artifacts each**.

- [ ] Dependency mapping (upstream resources)
- [ ] Remediation steps for migration
- [ ] 2 artifacts per customer (Azure Migrate / Movere / 3P / checklist / templates / questionnaires / project plans)

See \`src/content/docs/module-b/2-1-workload-assessment.mdx\`."

create_issue "B.3.1 — Solution Design" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 unique customers** (last 12 months); **2 artifacts each**.

Solution design must cover:

- [ ] Application landscape (current infra / logical architecture / web apps)
- [ ] Performance benchmarks (rightsizing, data transfer)
- [ ] DevOps (repo, language, redesign vs backward compat, deployment process)
- [ ] AKS landing-zone design areas: IAM/RBAC, data sovereignty, app security, auditing
- [ ] Network architecture (hub-spoke, ingress, WAF via App Gateway, egress via Azure Firewall)
- [ ] Security tooling (Defender for Containers / 3P), continuous image scanning
- [ ] Namespace isolation + resource quotas
- [ ] Liveness / readiness probes
- [ ] Container Insights + alerting
- [ ] Secrets in Azure Key Vault
- [ ] Node-pool sizing (system + user) and environment isolation
- [ ] Networking plug-in choice (Azure CNI / Cilium) and ingress choice

See \`src/content/docs/module-b/3-1-solution-design.mdx\`."

create_issue "B.3.2 — Azure Well-Architected Review of Workloads" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 workloads/applications** (last 12 months); 2 pillars exported per customer.

- [ ] Well-Architected Review export with customer name and 2 pillars each
- [ ] Reliability + Operational Excellence + Security recommended as primary pillars for AKS

See \`src/content/docs/module-b/3-2-azure-well-architected-review.mdx\`."

create_issue "B.4.1 — Delivery" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 unique customers** (last 12 months); AKS or Azure Red Hat OpenShift.

- [ ] At least 2 of: signed SOWs, solution design docs, project plan + deployment sequence, architecture diagrams, as-built docs

See \`src/content/docs/module-b/4-1-delivery.mdx\`."

create_issue "B.5.1 — Service Validation and Testing" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 unique customers** (last 12 months).

- [ ] Test, validation, performance evaluation docs
- [ ] **Customer sign-off** on each

See \`src/content/docs/module-b/5-1-service-validation-testing.mdx\`."

create_issue "B.5.2 — Post-deployment Documentation" "module-b,$CYCLE_LABEL" \
  "Evidence for **3 unique customers** (last 12 months).

- [ ] CI/CD release lifecycle docs
- [ ] Post-deploy ops guidelines: SLA/SLO, triage, platform updates, growth planning

See \`src/content/docs/module-b/5-2-post-deployment-documentation.mdx\`."
