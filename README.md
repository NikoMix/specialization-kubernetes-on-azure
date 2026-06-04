# Kubernetes on Microsoft Azure — Advanced Specialization

> Engagement toolkit + audit evidence guide for Microsoft partners pursuing the
> **Kubernetes on Microsoft Azure Advanced Specialization** (audit checklist V2.5.1,
> active Jan 1 – Jun 30, 2026).

---

## 🎯 Purpose

This repository gives platform-engineering / SRE consultants a structured framework
to take a partner organisation from kickoff to a passed audit **and** a productised
AKS engagement offering. It includes:

- **Documentation site** (Astro / Starlight) with one page per Module A and Module B control, plus an Engagement Playbook (offering, qualification, discovery, WAF, reference architectures, customer deliverable templates) and Innersource governance
- **GitHub Issues** as the primary engagement task board — one issue per control with evidence checklists
- **Engagement Agent** — an AI assistant tuned for the AKS, ACR, ACA, AKS-on-Azure-Local and Arc-enabled scenarios
- **Automated issue creation** — recreates audit issues each year, 9 months before the next audit window

---

## 🚀 Getting Started

This repo is a **GitHub Template**. Click **"Use this template"** (not Fork) to create your own copy.

### 1. Use this template

Click **Use this template → Create a new repository** and choose your GitHub organisation.

### 2. Set your site URL

In `astro.config.mjs`, the site URL is read from the `ASTRO_SITE` environment variable.
Add it as a **repository variable** (not a secret):

- Go to your repo → **Settings → Secrets and variables → Actions → Variables**
- Add variable `ASTRO_SITE` = `https://YOUR_ORG.github.io/YOUR_REPO_NAME`

Optionally also add `ASTRO_GITHUB_URL` = `https://github.com/YOUR_ORG/YOUR_REPO_NAME`.

### 3. Enable GitHub Pages

Go to your repo → **Settings → Pages → Source** → select **GitHub Actions**.

### 4. Create the engagement issues

Go to **Actions → Create Audit Engagement Issues → Run workflow**.

### 5. Done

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

```bash
npm install
npm run dev
```

---

## 📁 Structure

```
├── .github/
│   ├── agents/engagement-agent.agent.md   # GitHub Custom Agent definition
│   ├── memories/mdx-content.md            # MDX authoring rules
│   ├── scripts/create-issues.sh           # Issue creation script
│   └── workflows/
│       ├── deploy.yml                     # Build & deploy to GitHub Pages
│       └── create-issues.yml              # Annual issue creation
└── src/content/docs/
    ├── index.mdx / overview.mdx / requirements.mdx / audit-process.mdx / ...
    ├── module-a/                          # Controls A.1.1 – A.3.3 (Azure Essentials Cloud Foundation)
    ├── module-b/                          # Controls B.1.1 – B.5.2 (Kubernetes on Azure workload)
    ├── engagement/                        # Offering, qualification, discovery, WAF, reference architectures, customer deliverable templates
    └── innersource/                       # Contributing, content governance, roadmap
```

---

## 📄 License

Content is provided for partner enablement purposes. Refer to your Microsoft Partner
Agreement for usage terms.
