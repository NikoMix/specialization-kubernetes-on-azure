+++
title = "Documentation"
supertitle = "Kubernetes on Microsoft Azure"
description = "Audit evidence guide and engagement playbook for the Kubernetes on Microsoft Azure Advanced Specialization (V2.5.1)."
lede = "Everything needed to take a partner organisation from kickoff to a passed audit, and to productise the same material as a repeatable AKS engagement."
weight = 10
# Keeps the section out of the home page's "Explore sections" grid, which would
# otherwise duplicate the curated card grid on the home page itself.
hidden = true

# Control pages are reference material with no publication date, so they are
# excluded from the home page's "Latest" rail. Sections are untouched.
[[cascade]]
  hidden = true
  [cascade.target]
    kind = "page"
+++

The audit is **evidence-driven**. Every control page follows the same shape:

| Section | What it gives you |
|---|---|
| What the Auditor Checks | The auditor's framing, plus the questions they typically ask |
| Required Evidence Checklist | The artifacts that satisfy the control, and accepted formats |
| Evidence Guidance | How to actually produce each artifact |
| Evidence Status | A grid to fill in with owner, status and dates |
| Common Gaps | The failures that cost partners a Pass, and how to avoid them |

Start with the [Overview](/docs/overview), confirm the
[Pre-Qualification Requirements](/docs/requirements), then work
[Module A](/docs/module-a) and [Module B](/docs/module-b) in parallel using the
[Evidence Tracker](/docs/evidence-tracker).
