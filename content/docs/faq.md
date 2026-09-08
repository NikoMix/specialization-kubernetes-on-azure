+++
title = "Frequently Asked Questions"
description = "Common questions from partners during the Kubernetes on Microsoft Azure Advanced Specialization (V2.5.1) engagement."
weight = 90
toc = true
+++

## Pre-Qualification

### Which Solutions Partner designation do we need?

Either **Solutions Partner for Digital & App Innovation (Azure)** or **Solutions Partner for Data & AI (Azure)** — only **one** is required.

### How many CKA / CKAD holders do we need?

**Two (2) full-time employees**, each holding **at least one** of: CKA, CKAD, Red Hat OpenShift Developer, Red Hat OpenShift Administrator. One person holding multiple certs still counts as one individual.

### Can the same customer be used across multiple controls?

Yes. The same customer can be used across multiple controls, and a single case study can be referenced repeatedly. Module A controls need **2 unique customers** combined; Module B controls need **3 unique customers** combined.

### Can a contractor's certification count?

The checklist says "currently full-time employees". Some auditors will accept long-term contractors with an HR-signed letter, but the safer position is **W-2 / payroll employee**. Resolve any ambiguity with ISSI at kickoff.

### Do we need ACR thresholds like other specializations?

No. The Kubernetes on Azure specialization does **not** require Azure Consumed Revenue thresholds. The performance gate is the **2-FTE certification minimum** (B.1.1) and **3 reference customers** with deployments in the last 12 months.

---

## Audit Process

### How long does the audit take?

For well-prepared partners: **~4–6 weeks** from audit request to badge publication. With Gap Review: **~6–8 weeks**. The audit day itself is **4 hours (Module B only)** or **8 hours (A+B combined)**.

### Who conducts the audit?

**Information Security Systems International, LLC (ISSI)** — Microsoft's approved third-party auditor.

### What if we fail the audit?

You will move into **Gap Review**: receive a Gap Report within 2 business days, acknowledge within 2 business days, and complete a Gap Review Meeting within 15 calendar days. If you still cannot satisfy the auditor at the Gap Review Meeting, the audit is failed and you must restart the application process.

### Can we anonymise customer names?

Yes — use "Customer A / B / C" in your evidence package. Be prepared for ISSI to ask probing questions about the engagement so they can confirm depth. They will not contact your customers directly.

### How long is the specialization valid?

A Pass result is valid for **two (2) years**.

---

## Module A specifics

### Can we waive Module A?

Yes if you have **either** of:

- A Pass result for any Azure specialization Module A+B audit within the last **2 years**, **OR**
- A Pass result for **AEMSP V1.9+ Module 3.A** within the last year

Repeated sequential waivers may trigger a required Module A audit at A+B renewal — check with `azureAS@microsoft.com` if in doubt.

### Is the FinOps Review actually required for A.1.1?

Yes. From V2.5 onwards, the **FinOps Review** is required for all partners and specializations, alongside the **Cloud Adoption Strategy Evaluator (CASE)** assessment. The optional Advisor Assessment can supplement but does not replace the FinOps Review.

### What counts as the "sanitized artifact" in A.3.3?

Any **one** of these (timestamped, traceable to a specific pipeline run, free of PII / customer IP):

- Security scan report (CodeQL, Trivy, secret scanning, push protection)
- Monitoring dashboard export (Azure Monitor, Log Analytics)
- Audit-ready YAML pipeline file showing integrated security tasks
- Software Bill of Materials (SBOM)
- Azure Policy compliance snapshot

### Does ALZ require all three of Identity + Networking + Resource Organization?

Yes, except for the **Analytics on Azure** and **Data Warehouse Migration to Azure** specializations (special-case waiver where only Resource Organization is required if no Identity / Networking is deployed). For Kubernetes on Azure, **all three** are required.

---

## Module B specifics

### What's the difference between B.2.1 and B.3.1?

**B.2.1 (Workload Assessment)** is pre-migration / pre-deployment planning — dependency mapping and remediation steps for the workload being moved or built. **B.3.1 (Solution Design)** is the architecture itself — application landscape, performance benchmarks, DevOps, plus the deep AKS landing-zone design areas (IAM/RBAC, networking, security, namespaces, probes, monitoring, secrets).

### We only do greenfield AKS — do we still need B.2.1?

The checklist explicitly allows **B.3.2 (WAR) as alternative evidence for B.2.1** for partners using Kubernetes solely for greenfield scenarios.

### Which WAF pillars should we export for B.3.2?

The checklist requires **2 pillars per customer, 3 workloads minimum**. For AKS we recommend **Reliability** + one of **Security** or **Operational Excellence** — these map best to the depth of the AKS-specific design areas the auditor checks under B.3.1.

### What counts as "customer sign-off" for B.5.1?

A signed document confirming the customer is satisfied with the deployed solution. Acceptable formats: signed PDF, email from a named customer contact in a delivery / sponsor role, or a co-signed go-live acceptance certificate. Anonymise customer names but keep the original signatures verifiable on request.

### Does ARO (Azure Red Hat OpenShift) qualify for B.4.1?

Yes. The checklist explicitly lists **AKS** or **Azure Red Hat OpenShift** as eligible Azure scenarios for B.4.1.

---

## Evidence formats & logistics

### What file format do auditors want?

**PDF preferred**; Excel / Word / PowerPoint accepted for tracker documents and HLDs. Screenshots should be exported to PDF where possible. Use the naming convention `[ControlRef]_[DocumentType]_[Customer]_v[N].pdf`.

### Can we submit evidence via SharePoint?

ISSI typically accepts SharePoint, email, or their own portal. Agreed at kickoff.

### Do we need to keep evidence after the audit?

Yes — keep it for the full **2-year** specialization validity, and ideally until the next audit cycle completes.

{{% alert type="note" %}}
  Benefits and programmes change periodically. Confirm current benefits, audit fees, and
  payment terms with your PDM or on the
  [Microsoft Partner Network benefits page](https://partner.microsoft.com/en-us/partnership/partner-network/benefits).
{{% /alert %}}

