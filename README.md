# Kubernetes on Microsoft Azure — Advanced Specialization

> Engagement toolkit + audit evidence guide for Microsoft partners pursuing the
> **Kubernetes on Microsoft Azure Advanced Specialization** (audit checklist V2.5.1,
> active Jan 1 – Jun 30, 2026).

---

## 🎯 Purpose

This repository gives platform-engineering / SRE consultants a structured framework
to take a partner organisation from kickoff to a passed audit **and** a productised
AKS engagement offering. It includes:

- **Documentation site** (Hugo + the [MS Fluent](https://github.com/NikoMix/ms-hugo-theme) theme, consumed as a remote Hugo Module) with one page per Module A and Module B control, plus an Engagement Playbook (offering, qualification, discovery, WAF, reference architectures, customer deliverable templates) and Innersource governance
- **GitHub Issues** as the primary engagement task board — one issue per control with evidence checklists
- **Engagement Agent** — an AI assistant tuned for the AKS, ACR, ACA, AKS-on-Azure-Local and Arc-enabled scenarios
- **Automated issue creation** — recreates audit issues each year, 9 months before the next audit window

---

## 🚀 Getting Started

This repo is a **GitHub Template**. Click **"Use this template"** (not Fork) to create your own copy.

### 1. Use this template

Click **Use this template → Create a new repository** and choose your GitHub organisation.

### 2. Enable GitHub Pages

Go to your repo → **Settings → Pages → Source** → select **GitHub Actions**.

The `Build and Deploy to GitHub Pages` workflow reads the published URL from
`actions/configure-pages` and passes it to Hugo as `--baseURL`, so a fork needs
**no configuration change** — not even in `config/_default/hugo.toml`.

Optionally set a repository variable `SITE_URL` (Settings → Secrets and
variables → Actions → Variables) so the auto-created issues deep-link to your
published guide pages. It defaults to `https://<owner>.github.io/<repo>`.

### 3. Create the engagement issues

Go to **Actions → Create Audit Engagement Issues → Run workflow**.

### 4. Done

- Issues appear as your engagement task board 📋
- The documentation site deploys automatically on push to `main` 🌐
- Use the Engagement Agent for guided assistance 🤖

---

## 🤖 Engagement Agent

This repo ships with a **GitHub Custom Agent** — a purpose-built Copilot agent that
knows every audit control, the AKS baseline / secure baseline / multi-region / ACA /
AKS-on-Azure-Local reference architectures, and the common blockers for this
specialization.

Profile: [`.github/agents/engagement-agent.agent.md`](.github/agents/engagement-agent.agent.md)

Ask things like:

> *"What should we work on first?"*
> *"What evidence do we need for B.3.1 (Solution Design) on a multi-tenant AKS cluster?"*
> *"We only have 1 CKA-certified engineer — what's the fastest path to satisfy B.1.1?"*
> *"Customer wants a private cluster — point me at the right reference architecture and runbook."*

---

## 📅 Annual Audit Cycle

`Create Audit Engagement Issues` runs automatically (default: March 1st each year)
to create a fresh set of issues 9 months after the previous audit. Adjust the cron
in `.github/workflows/create-issues.yml` to match your audit month + 9.

---

## 🖥️ Local Development

Requires **Hugo extended v0.165.0+** and the **Go toolchain** (Hugo Modules are
Go modules). No Node dependencies, no `node_modules`.

```bash
hugo mod verify       # fetch the remote theme module and check it against go.sum
hugo server           # http://localhost:1313/
```

Before pushing, run what CI runs:

```bash
hugo --gc --minify
node .github/scripts/check-tables.mjs   # every Markdown table rendered as <table>
node .github/scripts/check-links.mjs    # every internal link carries the Pages sub-path
```

And before an audit, resolve every outbound link:

```bash
node .github/scripts/check-external-links.mjs
```

It catches 404s, **soft 404s** (HTTP 200 that lands on a `/notfound` page) and
silent redirects. It runs monthly via `link-check.yml` rather than in the deploy
workflow, so third-party downtime can never block a content change.

### The theme

The site uses [`NikoMix/ms-hugo-theme`](https://github.com/NikoMix/ms-hugo-theme)
as a **remote Hugo Module**, pinned in `go.mod` / `go.sum`. Nothing is vendored
and there is no git submodule. To move to a newer theme release:

```bash
hugo mod get -u github.com/NikoMix/ms-hugo-theme
git add go.mod go.sum && git commit
```

> **Note**
> `assets/scss/vendor/_chroma.scss` is a committed shim. The theme ships that
> file, but the Go module packer strips any directory named `vendor`, so it
> never reaches a Hugo Module consumer. Remove the shim once the theme renames
> that directory.

---

## 📁 Structure

```
├── .github/
│   ├── agents/engagement-agent.agent.md   # GitHub Custom Agent definition
│   ├── memories/hugo-content.md           # Hugo authoring rules
│   ├── scripts/
│   │   ├── create-issues.sh               # Issue creation (one per requirement)
│   │   ├── check-tables.mjs               # Guard: Markdown tables → <table>
│   │   ├── check-links.mjs                # Guard: internal links keep the base path
│   │   └── check-external-links.mjs       # Guard: outbound links still resolve
│   └── workflows/
│       ├── deploy.yml                     # Hugo build, guards, deploy to Pages
│       ├── link-check.yml                 # Monthly external link resolution
│       └── create-issues.yml              # Annual issue creation
├── config/_default/                       # hugo / module / markup / menus / params
├── assets/                                # brand mark, SCSS overrides
├── layouts/_shortcodes/download.html      # baseURL-safe download links
├── static/templates/                      # downloadable customer workfiles
└── content/
    ├── _index.md                          # home
    └── docs/
        ├── overview.md / requirements.md / audit-process.md / ...
        ├── module-a/                      # Controls A.1.1 – A.3.3
        ├── module-b/                      # Controls B.1.1 – B.5.2
        ├── engagement/                    # Offering, qualification, discovery, WAF,
        │                                  #   reference architectures, deliverables
        └── innersource/                   # Contributing, governance, roadmap
```

---

## 📄 License

Content is provided for partner enablement purposes. Refer to your Microsoft Partner
Agreement for usage terms.
