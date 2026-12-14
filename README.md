# `azure-terraform-modules`

[![Terraform Deploy](https://github.com/OWNER/azure-terraform-modules/actions/workflows/terraform-deploy.yml/badge.svg)](.github/workflows/terraform-deploy.yml)
[![Module Testing](https://github.com/OWNER/azure-terraform-modules/actions/workflows/module-testing.yml/badge.svg)](.github/workflows/module-testing.yml)
[![Terraform Lint](https://github.com/OWNER/azure-terraform-modules/actions/workflows/terraform-lint.yml/badge.svg)](.github/workflows/terraform-lint.yml)
[![Terraform Security Scan](https://github.com/OWNER/azure-terraform-modules/actions/workflows/terraform-security.yml/badge.svg)](.github/workflows/terraform-security.yml)
[![Terraform >= 1.9](https://img.shields.io/badge/Terraform-%3E%3D%201.9.0-623CE4?logo=terraform&logoColor=white)](https://developer.hashicorp.com/terraform)
[![Azure Verified Modules](https://img.shields.io/badge/Azure-Verified%20Modules-0078D4?logo=microsoftazure&logoColor=white)](https://azure.github.io/Azure-Verified-Modules/)
[![AzureRM ~> 4.0](https://img.shields.io/badge/AzureRM-~%3E%204.0-0078D4?logo=microsoftazure&logoColor=white)](https://registry.terraform.io/providers/hashicorp/azurerm/latest)
[![AzAPI ~> 2.12](https://img.shields.io/badge/AzAPI-~%3E%202.12-0078D4?logo=microsoftazure&logoColor=white)](https://registry.terraform.io/providers/azure/azapi/latest)

A production-grade collection of composable, security-hardened Terraform modules powered by Microsoft's official **Azure Verified Modules (AVM)** (`Azure/avm-res-*`), built with Zero-Trust defaults, strict input validation, automated CI/CD quality gates, and `nonprod` -> `prod` promotion stacks.

---

## Highlights & Engineering Standards

- **Zero-Trust Security by Default**: Private-first networking (`public_network_access_enabled = false`, `default_outbound_access_enabled = false`, no public VM IPs), RBAC-first Key Vault, Microsoft Entra ID OAuth for Storage, TLS 1.2 enforcement, Trusted Launch, and host-level encryption.
- **Powered by Azure Verified Modules (AVM)**: Every module under `modules/` wraps Microsoft's official [`Azure/avm-res-*`](https://azure.github.io/Azure-Verified-Modules/) registry modules (`azurerm ~> 4.0` + `azapi ~> 2.12`) instead of custom raw resources, adding organization-wide Zero-Trust defaults, mandatory governance tags (`application`, `environment`, `function`, `provisioned_by = "Terraform"`), and input validation.
- **Standardized Azure Naming Convention**: All resources follow `azu-<res(max 4)>-<appname>-<location>-<environment>-<index>` (e.g., `azu-snet-stest-eus2-nonprod-01`), with compact `azust...` / `azukv...` naming when Azure's 24-character limit applies.
- **Defense-in-Depth Validation**: Strong `validation` blocks (`cidrnetmask()`, Azure naming regexes, `nonprod`/`prod` enforcement, SKU enums, numeric boundaries) catch misconfigurations before `plan`.
- **Automated DevOps Pipelines**:
  - `terraform fmt -check`, matrix `terraform validate`, and native `terraform test` (`examples/<module>/tests/*.tftest.hcl`)
  - `tflint` with `tflint-ruleset-azurerm`
  - `Trivy` + `Checkov` static security/compliance scanning with GitHub SARIF reporting
  - OIDC-authenticated `init` -> `validate` -> `plan` -> approval-gated `apply` workflow ([`terraform-deploy.yml`](.github/workflows/terraform-deploy.yml))

---

## Module Catalog

| Module | Upstream Azure Verified Module (AVM) | Key Security & Design Defaults | Docs |
| :--- | :--- | :--- | :--- |
| `resource-group` | `Azure/avm-res-resources-resourcegroup/azurerm` (`~> 0.5`) | Azure naming validation, optional `CanNotDelete`/`ReadOnly` lock | [README](modules/resource-group/README.md) |
| `virtual-network` | `Azure/avm-res-network-virtualnetwork/azurerm` (`~> 0.23`) | CIDR validation, custom DNS, DDoS plan & VNet encryption support | [README](modules/virtual-network/README.md) |
| `network-security-group` | `Azure/avm-res-network-networksecuritygroup/azurerm` (`~> 0.7`) | Declarative security rules with priority/protocol/direction validation | [README](modules/network-security-group/README.md) |
| `subnet` | `Azure/avm-res-network-virtualnetwork/azurerm//modules/subnet` (`~> 0.23`) | `default_outbound_access_enabled = false`, delegations, v4 PE policies | [README](modules/subnet/README.md) |
| `virtual-machine` | `Azure/avm-res-compute-virtualmachine/azurerm` (`~> 0.22`) | SSH-only auth, Trusted Launch, host encryption, Managed Identity | [README](modules/virtual-machine/README.md) |
| `storage-account` | `Azure/avm-res-storage-storageaccount/azurerm` (`~> 0.11`) | TLS 1.2, no public access/shared keys, Entra auth, versioning, 30d soft delete | [README](modules/storage-account/README.md) |
| `key-vault` | `Azure/avm-res-keyvault-vault/azurerm` (`~> 0.13`) | RBAC enabled, Purge Protection, 90d soft delete, `Deny` network ACLs | [README](modules/key-vault/README.md) |
| `private-endpoint` | `Azure/avm-res-network-privateendpoint/azurerm` (`~> 0.3`) | Deterministic NIC/PSC naming, Private DNS Zone Group integration | [README](modules/private-endpoint/README.md) |

---

## Quick Start

Deploy a workload (for example `workloads/stest/nonprod.tfvars`) through [`build-scripts/`](build-scripts):

```bash
git clone https://github.com/OWNER/azure-terraform-modules.git
cd azure-terraform-modules/build-scripts

terraform init -backend=false
terraform validate

# Plan against remote state and workload tfvars
terraform plan -var-file="../workloads/stest/nonprod.tfvars"
```

Key folders:
- [`modules/`](modules) - Reusable AVM-backed modules with `locals.tf` naming & mandatory tags, `examples/<module>/vars/example.tfvars`, and `examples/<module>/tests/*.tftest.hcl`.
- [`build-scripts/`](build-scripts) - Centralized Terraform root stack (`providers.tf`, `locals.tf`, `main.tf`, `variables.tf`, `outputs.tf`).
- [`workloads/`](workloads) - Environment-specific `.tfvars` (`workloads/stest/nonprod.tfvars` and `workloads/stest/prod.tfvars`) deployed via `build-scripts/`.

---

## Repository Structure

```text
azure-terraform-modules/
├── modules/
│   ├── resource-group/          # providers.tf, locals.tf, main.tf, variables.tf, outputs.tf, examples/resource-group/{vars/,tests/}, README.md
│   ├── virtual-network/         # providers.tf, locals.tf, main.tf, variables.tf, outputs.tf, examples/virtual-network/{vars/,tests/}, README.md
│   ├── network-security-group/  # providers.tf, locals.tf, main.tf, variables.tf, outputs.tf, examples/network-security-group/{vars/,tests/}, README.md
│   ├── subnet/                  # providers.tf, locals.tf, main.tf, variables.tf, outputs.tf, examples/subnet/{vars/,tests/}, README.md
│   ├── virtual-machine/         # providers.tf, locals.tf, main.tf, variables.tf, outputs.tf, examples/virtual-machine/{vars/,tests/}, README.md
│   ├── storage-account/         # providers.tf, locals.tf, main.tf, variables.tf, outputs.tf, examples/storage-account/{vars/,tests/}, README.md
│   ├── key-vault/               # providers.tf, data.tf, locals.tf, main.tf, variables.tf, outputs.tf, examples/key-vault/{vars/,tests/}, README.md
│   └── private-endpoint/        # providers.tf, locals.tf, main.tf, variables.tf, outputs.tf, examples/private-endpoint/{vars/,tests/}, README.md
├── build-scripts/
│   ├── providers.tf
│   ├── locals.tf
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
├── workloads/
│   └── stest/
│       ├── nonprod.tfvars
│       └── prod.tfvars
├── .github/workflows/
│   ├── terraform-deploy.yml
│   ├── module-testing.yml
│   ├── terraform-lint.yml
│   └── terraform-security.yml
├── docs/
│   ├── architecture.md
│   └── deployment-guide.md
├── .gitignore
├── .tflint.hcl
└── README.md
```

---

## Documentation

- [Architecture Overview & Diagrams](docs/architecture.md)
- [Deployment, Remote State & OIDC Guide](docs/deployment-guide.md)
