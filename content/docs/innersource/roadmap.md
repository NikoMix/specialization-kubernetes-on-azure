+++
title = "Roadmap & Backlog"
linkTitle = "Roadmap"
description = "Public backlog for the AKS specialization toolkit — planned content, open improvements, and known gaps."
weight = 30
toc = true
+++

## When to use this

Reference this page in PR conversations and engagement retros. It is the canonical
"what's next" for the toolkit.

---

## Inputs

- Open GitHub Issues tagged `roadmap`
- Lessons learned from hypercare exits
- Upcoming AKS / Azure roadmap items (public)

---

## Now (this quarter)

| Item | Driver | Status |
|---|---|---|
| Migrate the site to Hugo + the MS Fluent theme (remote Hugo Module) | Initial scaffold | ✅ in flight |
| Module A + B control pages authored from V2.5.1 checklist | Audit prep | ✅ done |
| Engagement playbook + deliverable templates | Engagement productisation | ✅ done |
| Innersource pages + governance | Toolkit hygiene | ✅ done |
| First reference customer engagement using this toolkit | Field validation | ⬜ pending |

## Next (next quarter)

- Add **AKS Automatic** reference architecture variant
- Add **AI inference on AKS** pattern (GPU node pools, KAITO, vLLM)
- Add **vCluster multi-tenancy** pattern for hard isolation
- Add a **FinOps allocation** addendum to the LLD template (tag standards, Kubecost
  / OpenCost integration)
- Build a CI check that fails on un-escaped `<` MDX issues
- Build a CI check that fails on dotted filenames under `content/docs/`
- Build a sync script that diffs this toolkit's IA against `specialization-ai-apps`

## Later (next 2 quarters)

- Companion repo: **AKS landing-zone reference IaC** with both Bicep and Terraform
  AVM modules (linked from [reference architectures](/docs/engagement/reference-architectures))
- Companion repo: **GitOps starter** (Flux v2 layout with app-of-apps, sealed-secrets,
  Kyverno baseline)
- Multi-cloud pages for ARO (Azure Red Hat OpenShift) variants
- Sovereign-cloud (Gov / EU sovereign) specific pages
- Auto-generated control coverage report from audit-evidence frontmatter

## Known gaps (looking for owners)

| Gap | Why it matters | Owner |
|---|---|---|
| No content for Windows-only AKS engagements | Some customers are .NET Framework-bound | ⬜ unowned |
| No content for AKS edge / disconnected | Several enterprise + sovereign asks | ⬜ unowned |
| No FinOps-first engagement variant | Customers asking for cost-led engagements | ⬜ unowned |
| No CKS-specific certification path content | Security pillar evidence gap | ⬜ unowned |

---

## Output

A repo where every contributor knows what to pick up next, and every practice lead can
plan capacity against upcoming work.

---

## Reuse & contribute back

To add an item: open an issue tagged `roadmap`, link it here in a PR, and assign
yourself or an owner.

