# Hugo content authoring rules

**Scope:** `content/**/*.md`

The site is built with **Hugo** (extended edition, v0.165.0+) using the
[`github.com/NikoMix/ms-hugo-theme`](https://github.com/NikoMix/ms-hugo-theme)
theme, consumed as a **remote Hugo Module** — there is no theme copy in this
repository.

Control pages follow a **strict template** so the Engagement Agent and the
auto-generated GitHub Issues stay synchronised. Follow these rules whenever
editing or creating content.

## ⚠️ The two failure modes that survive a green build

Hugo exits `0` in both cases below. A successful build is *not* evidence that
the page is correct, which is why `.github/workflows/deploy.yml` runs two guards
after every build, on pull requests as well as pushes.

### 1. Tables

Almost every page carries an evidence checklist, an evidence-status grid and a
common-gaps table. Tables render through the theme's
`layouts/_markup/render-table.html` render hook and depend on
`markup.goldmark.extensions.table = true` in `config/_default/markup.toml`.

`.github/scripts/check-tables.mjs` asserts **per page** that the number of
Markdown tables in the source equals the number of `<table>` elements in the
rendered HTML. Do not disable it.

Write tables as plain GFM:

```md
| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | **Design Document** | PDF, Word | ⬜ |
```

### 2. Internal links and the GitHub Pages sub-path

The site publishes to a **project** Pages URL, so `baseURL` carries a repository
sub-path. Two different mechanisms resolve links, and they take opposite inputs:

| Where the link lives | Write it as | Resolved by |
|---|---|---|
| A Markdown link — `[text](…)` | `/docs/module-b/3-1-solution-design` — leading slash, **no trailing slash** | The theme's link render hook, via `.Page.GetPage` |
| A shortcode attribute or config value — `href=`, `url =`, `linkUrl =` | `docs/overview/` — **no leading slash** | `relURL`, which leaves an already-absolute path untouched |

A trailing slash makes `.Page.GetPage` miss for section pages; a leading slash
makes `relURL` a no-op. Either one emits a link that 404s only in production.
`.github/scripts/check-links.mjs` fails the build on both.

Files under `static/` are linked with the `download` shortcode, never a raw
Markdown link:

```md
{{</* download href="templates/audit/evidence-tracker.xlsx" label="evidence-tracker.xlsx" */>}}
```

## Front matter

TOML, delimited by `+++`:

```toml
+++
title = "B.3.1 – Solution Design"
linkTitle = "3.1 Solution Design"
description = "One-sentence summary used by the theme, search and the meta description."
weight = 30
toc = true
modules = ["Module B"]
+++
```

| Key | Purpose |
|---|---|
| `title` | Page heading and `<title>` |
| `linkTitle` | Short label used in the docs navigation rail |
| `description` | Lede under the heading, plus meta description |
| `weight` | Ordering in the navigation rail (lower first) |
| `toc` | Table of contents; `true` for control pages |
| `modules` | Taxonomy term, `"Module A"` or `"Module B"` |

## Control page template (Module A / Module B)

Every file in `content/docs/module-a/` and `content/docs/module-b/` must follow
this structure:

```md
## What the Auditor Checks

<Short prose paragraph>

**Typical questions:**
- <Q1>

---

## Required Evidence Checklist

| # | Evidence Item | Accepted Formats | Status |
|---|---|---|---|
| 1 | **<Item name>** | PDF, Word, Excel | ⬜ |

{{%/* alert type="tip" */%}}
<Optional shortcut or pro tip>
{{%/* /alert */%}}

---

## Evidence Guidance

### <Item 1 name>
<How to produce / collect it>

---

## Evidence Status

| Item | Owner | Status | Last Updated | Notes |
|---|---|---|---|---|
| <Item 1> | | ⬜ Not started | | |

---

## Common Gaps

| Gap | Remediation |
|---|---|
| <Gap> | <How to prevent it> |
```

## Status icons (mandatory)

Use only these three icons in a `Status` column:

| Icon | Meaning |
|---|---|
| `⬜` | Not started |
| `🟡` | In progress |
| `✅` | Complete |

## Shortcodes available from the theme

`alert` · `cards` · `card` · `tabs` · `tab` · `accordion` · `badge` · `button` ·
`columns` · `icon` · `figure` · `video`, plus this repository's own `download`.

Use `{{%/* … */%}}` (percent) when the shortcode body is Markdown — `alert`,
`tab`, `accordion`, `columns`. Use `{{</* … */>}}` (angle) otherwise.

Prefer the Markdown alert syntax where no custom title is needed; it renders
through the theme's blockquote render hook:

```md
> [!NOTE]
> Useful information a reader should know.
```

Recognised types: `NOTE`, `TIP`, `IMPORTANT`, `WARNING`, `CAUTION`.

Card icons must be a file name from the theme's `assets/svg/icons/`, e.g.
`checkmark`, `list`, `document`, `star`, `flash`, `collections`, `shield`,
`lightbulb`, `book`, `grid`.

Unlike the previous MDX build, `<` in prose needs no escaping — Goldmark is not
JSX. Write `target < 2 business days` directly.

## Cross-references

- Control numbers in prose always use dots: `A.2.1`, `B.3.1`. Never `A2.1` or just `2.1`.
- Cross-link controls with the absolute logical path and no trailing slash:
  `[B.3.1](/docs/module-b/3-1-solution-design)`.
- Filenames use hyphens, never dots: `3-1-solution-design.md`.
- Never link to GitHub Issues by hard-coded number — they vary per fork.

## When evidence requirements change

If you add, remove, or reword an evidence item on a control page, you **must**
make the matching edit in `.github/scripts/create-issues.sh` so the
auto-created issue checkboxes stay aligned. The doc and the issue are a single
source of truth in two forms.

## Local build

```sh
hugo mod verify       # fetch the remote theme module and check it against go.sum
hugo server           # http://localhost:1313/
```

Before pushing:

```sh
hugo --gc --minify
node .github/scripts/check-tables.mjs
node .github/scripts/check-links.mjs
```

`node .github/scripts/check-external-links.mjs` resolves every external link in
`content/` and flags 404s, **soft 404s** (HTTP 200 that lands on `/notfound` —
`partner.microsoft.com` does this) and silent redirects. It runs on a schedule
rather than in the deploy workflow because it depends on third-party uptime.
Run it before an audit: Microsoft Learn moved four of this repository's six
reference-architecture URLs within one audit cycle.

## Theme packaging caveat

`assets/scss/vendor/_chroma.scss` is committed to this repository as a shim.
The theme ships that file, but the Go module packer strips any directory named
`vendor`, so it never reaches a consumer that imports the theme as a Hugo
Module and `@import "vendor/chroma"` fails the build. Delete the shim once the
theme renames that directory.
