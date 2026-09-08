+++
title = "Low-Level Design (LLD) Template"
linkTitle = "LLD Template"
description = "Fill-in template for the AKS engagement LLD — exact IaC module values, addon config, IPAM, Entra IDs, Key Vault policies, GitOps manifests."
weight = 20
toc = true
+++

The Word version is sectioned to match the IaC modules and parameters listed below.

{{% alert type="tip" title="Download the workfile" %}}
{{< download href="templates/deliverables/lld-template.docx" label="lld-template.docx" >}}
{{% /alert %}}

## When to use this

After the [HLD](/docs/engagement/deliverables/hld-template) is signed off. The LLD is the build-ready document — a
new engineer should be able to deploy the cluster end-to-end using only the LLD + IaC
repo.

---

## Inputs

- Signed HLD
- IaC repo (Bicep / Terraform / ALZ Accelerator fork)
- Entra tenant + subscription IDs

---

## Template

### 1. Subscription & tenant identifiers

| Item | Value |
|---|---|
| Tenant ID | |
| Platform subscription ID | |
| Landing-zone subscription ID(s) | |
| Resource group naming convention | |

### 2. IaC module reference

| Module | Source | Version | Notes |
|---|---|---|---|
| AKS | (AVM / ALZ / custom) | | |
| ACR | | | |
| Networking | | | |
| Key Vault | | | |
| Log Analytics | | | |
| Managed Prometheus | | | |
| Managed Grafana | | | |

### 3. AKS cluster parameter values

| Parameter | Value |
|---|---|
| Cluster name | |
| Location | |
| Kubernetes version | |
| API server access (private / authorized IP) | |
| Network plugin (azure / azure overlay / azure cilium) | |
| Service CIDR | |
| Pod CIDR | |
| DNS service IP | |
| OIDC issuer | enabled |
| Workload Identity | enabled |
| Image cleaner | enabled |
| Defender add-on | enabled |
| Azure Policy add-on | enabled |
| Container Insights | enabled (workspace ID below) |

### 4. Node pools

| Pool | SKU | OS | Count (min/max) | AZ | Mode | Taints / labels |
|---|---|---|---|---|---|---|
| system | | Linux | | 1,2,3 | System | CriticalAddonsOnly=true:NoSchedule |
| user-linux | | Linux | | 1,2,3 | User | |
| user-windows (opt) | | Windows | | 1,2,3 | User | |
| gpu (opt) | | Linux | | 1,2,3 | User | nvidia.com/gpu=true:NoSchedule |

### 5. Network IPAM

| Subnet | CIDR | Use |
|---|---|---|
| aks-nodes | | Node IPs |
| aks-pods (if dynamic IP) | | Pod IPs |
| ingress | | App Gateway for Containers |
| firewall | | Azure Firewall |
| private-endpoints | | PEs for Key Vault / ACR / etc |

### 6. Entra identifiers

| Identity | Object ID |
|---|---|
| Cluster admin group | |
| Per-namespace RBAC groups | (one row per namespace) |
| User-assigned managed identity (control plane) | |
| Workload identities | (one row per workload) |

### 7. Key Vault policy

- Access model: **RBAC** (recommended)
- Role assignments per identity (cluster MI: `Key Vault Secrets User`; CSI driver per workload)
- Soft delete + purge protection enabled
- Private endpoint required

### 8. Flux source + kustomization layout

```text
gitops-repo/
├── clusters/
│   └── <cluster-name>/
│       ├── flux-system/
│       ├── infrastructure.yaml      # → ./infrastructure
│       └── apps.yaml                 # → ./apps
├── infrastructure/
│   ├── ingress/
│   ├── monitoring/
│   ├── security/
│   └── kustomization.yaml
└── apps/
    ├── base/<app>/
    └── overlays/<env>/<app>/
```

### 9. Observability config

- Log Analytics workspace ID
- Container Insights data collection rule (DCR) ID
- Managed Prometheus DCR + DCE IDs
- Managed Grafana resource ID
- Alert rules (table — name, query, severity, action group)
- SLO definitions (table — workload, indicator, objective, window)

### 10. Security config

- Defender for Containers plan
- Azure Policy initiative ID + scope
- Deployment Safeguards level (Warning / Enforcement)
- Image signing keys (Notation cert chain reference)
- Admission control (Gatekeeper constraint templates list)

### 11. Backup for AKS config

- Vault name + region
- Pairs (cluster ↔ vault)
- Schedule + retention
- Cross-region copy target

### 12. Runbook references

Link each [runbook](/docs/engagement/deliverables/runbook-template) to the LLD section it operates on.

### 13. Acceptance tests

- Cluster build smoke tests
- GitOps reconciliation smoke tests
- Security baseline checks (Defender Secure Score ≥ X)
- Backup restore test
- DR drill test

---

## Output

Signed LLD PDF + linked IaC repo — primary evidence for B.3.1 alongside HLD.

---

## Reuse & contribute back

If a section is too prescriptive for a customer (e.g., they don't use App Gateway for
Containers), leave it intentionally blank and propose either an alternative module or a
"variant" of the LLD for that path.

