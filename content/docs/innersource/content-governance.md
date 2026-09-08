+++
title = "Content Governance"
description = "Content lifecycle (Draft → Reviewed → Endorsed → Deprecated), ownership, and review cadence for this toolkit."
weight = 20
toc = true
+++

## When to use this

Every contributor + reviewer should read this once. It describes how content is
governed in this repo.

---

## Inputs

- Practice leads identified in `CODEOWNERS`
- Audit calendar (re-cert cadence)
- Engagement retro outputs

---

## Lifecycle

| State | Meaning | Visual cue |
|---|---|---|
| **Draft** | Authored, not yet reviewed by practice lead | `🟡 Draft` badge in page title |
| **Reviewed** | Reviewed by practice lead, suitable for engagement use | no badge (default) |
| **Endorsed** | Used in ≥3 engagements without major issues; default reference | `✅ Endorsed` badge |
| **Deprecated** | Superseded; do not use in new engagements | `⚠️ Deprecated — see X` banner |

State is tracked in the page frontmatter, e.g.:

```yaml
---
title: ...
governance:
  state: endorsed
  owner: aks-platform-lead
  last_reviewed: 2025-03-01
---
```

(The build does not currently enforce this — it is convention until a script is added.)

## Ownership

| Content area | Owner role |
|---|---|
| Module A controls | Engagement / audit lead |
| Module B controls | AKS platform lead |
| Engagement playbook (offering, qualification, discovery) | Engagement lead |
| WAF assessment | AKS platform lead + security lead |
| Reference architectures | AKS platform lead |
| Deliverable templates (HLD / LLD / runbooks / KT / hypercare) | AKS platform lead |
| Innersource | Engagement lead |

`CODEOWNERS` should reflect this — update it when the org changes.

## Review cadence

| Trigger | Action |
|---|---|
| Audit re-cert window opens | Full toolkit review (all Module A + B pages); update for any V**x.y** checklist changes |
| Microsoft announces new reference architecture | Update reference-architecture catalogue within 1 sprint |
| AKS GA of a feature referenced in evidence guidance | Update the page within 1 sprint |
| New engagement completes hypercare | Harvest ≥3 lessons learned (see [contributing](/docs/innersource/contributing)) |
| Quarterly | Sweep `🟡 Draft` pages — promote to Reviewed or close |

## Deprecation policy

- Mark deprecated content with `⚠️ Deprecated` banner at the top + link to the successor
- Keep deprecated pages live for ≥1 audit cycle to avoid breaking links to previous engagements
- After 1 audit cycle, delete and add a redirect note in the changelog

## Quality bar

- All Markdown links resolve (`node .github/scripts/check-links.mjs` must pass)
- All control pages follow the 5-section template
- All engagement / innersource pages follow the 5-section template
- MDX gotchas (see `.github/memories/mdx-content.md`) — no unescaped `<` before letter/digit/space, no dots in filenames

---

## Output

A toolkit that survives staff changes and audit cycle updates without rot.

---

## Reuse & contribute back

When a state transition (Draft → Reviewed → Endorsed → Deprecated) is unclear, open a
PR that proposes the transition; the practice lead approves or pushes back.

