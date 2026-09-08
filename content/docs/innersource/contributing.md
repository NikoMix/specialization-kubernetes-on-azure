+++
title = "Contributing to this toolkit"
linkTitle = "Contributing"
description = "How to contribute audit-evidence improvements, engagement-playbook updates, and lessons learned back to the toolkit."
weight = 10
toc = true
+++

## When to use this

Every engagement should leave the toolkit better than it found it. Use this page when
you have:

- A new template, runbook, or reference architecture
- A correction to an existing control page
- A lesson learned from a customer incident or audit response

---

## Branch + PR model

- `main` is always deployable
- Branch naming: `feat/<short-slug>`, `fix/<short-slug>`, `docs/<short-slug>`, `lesson/<short-slug>`
- Open a PR using the [pull-request template](/docs/innersource) and link the relevant Issue
- Reviews use **CODEOWNERS** routing — the right practice lead is auto-requested
- Merge after 1 review + green build

## What to contribute

### Audit-evidence improvements

If a control page is missing evidence guidance or has stale links:

1. Open a [control-improvement issue](/docs/innersource)
2. Reference the Module A / B control number (e.g., `B.3.1`)
3. PR the change with before / after evidence example if possible

### Template improvements

If an HLD / LLD / runbook / KT / hypercare template is consistently insufficient:

1. Open a [template-improvement issue](/docs/innersource)
2. Propose a PR that updates the template **and** documents the trigger in the
   "Reuse & contribute back" section of that template

### Reference architectures

A new architecture variant (e.g., AKS Automatic SaaS pattern, GPU inference, vCluster
multi-tenancy):

1. Add a new section in [reference architectures](/docs/engagement/reference-architectures)
2. Include: when-to-use, IaC link, diagram, common gotchas
3. Tag the PR with `reference-architecture` label

### Lessons learned

After every engagement, **at least three** lessons should be filed:

1. Open a [lesson-learned issue](/docs/innersource) per lesson
2. Tag with the relevant Module B control or WAF pillar
3. Convert any lesson into a concrete content PR within 2 sprints

## Reviewer expectations

- Run `hugo --gc --minify` locally before pushing, then `node .github/scripts/check-tables.mjs`
  and `node .github/scripts/check-links.mjs` — both guards should be
  resolved
- For control page edits: confirm the **What auditor checks → Required evidence →
  Guidance → Status → Common gaps** structure is preserved
- For engagement / innersource edits: confirm the **When to use → Inputs → Steps /
  Template → Output → Reuse & contribute back** structure is preserved
- Cross-link generously — prefer relative links

## Code of conduct

Be kind. Assume good intent. Critique the content, not the contributor.

