# Architecture Overview

`azure-terraform-modules` is structured around **composable, single-responsibility wrapper modules powered by Microsoft's official Azure Verified Modules (AVM)** (`Azure/avm-res-*`). Each module adds standardized organization naming/CIDR validation and Zero-Trust defaults while delegating resource lifecycle to AVM's tested `azurerm` + `azapi` implementations.

---

## Reference Zero-Trust Topology

The [`build-scripts/`](../build-scripts) root stack composes all eight AVM-backed modules using workload `.tfvars` from [`workloads/`](../workloads) into a segmented, private-first network:

```mermaid
flowchart TB
  subgraph RG["Resource Group (Optional CanNotDelete Lock)"]
    subgraph VNet["Virtual Network (10.20.0.0/16)"]
      subgraph WorkloadSubnet["snet-workload (10.20.1.0/24)"]
        NSG["Network Security Group (Least-Privilege Rules)"]
        VM["Linux Virtual Machine (Trusted Launch, Managed Identity, No Public IP)"]
      end

      subgraph EndpointSubnet["snet-private-endpoints (10.20.2.0/24)"]
        PEKV["Private Endpoint (Key Vault)"]
        PEST["Private Endpoint (Storage Blob)"]
      end
    end

    KV["Azure Key Vault (RBAC Enabled, Purge Protection, Public Access Off)"]
    ST["Azure Storage Account (TLS 1.2, Entra Auth, Public Access Off)"]
    DNS["Private DNS Zones (privatelink.vaultcore / privatelink.blob)"]
  end

  NSG --> WorkloadSubnet
  VM -- "RBAC: Key Vault Secrets User" --> PEKV
  VM -- "Private Link" --> PEST
  PEKV --> KV
  PEST --> ST
  PEKV -. "Auto DNS Registration" .-> DNS
  PEST -. "Auto DNS Registration" .-> DNS
```

---

## Module Composition & Dependency Graph

Modules avoid tight circular dependencies by accepting primitive IDs (`resource_group_name`, `subnet_id`, `network_security_group_id`, `private_connection_resource_id`) rather than embedding child resources monolithically:

```mermaid
flowchart LR
  RG["resource-group"] --> VNet["virtual-network"]
  RG --> NSG["network-security-group"]
  VNet --> Subnet["subnet"]
  NSG --> Subnet
  Subnet --> VM["virtual-machine"]
  RG --> ST["storage-account"]
  RG --> KV["key-vault"]
  VM -- "Managed Identity Principal ID" --> KV
  Subnet --> PE["private-endpoint"]
  ST --> PE
  KV --> PE
```

---

## Core Design Principles

### 1. Security-by-Default (Zero-Trust Posture)
Every module ships with hardened defaults aligned with CIS Microsoft Azure Foundations and Azure Security Benchmark:
- **Network Isolation**: `storage-account` and `key-vault` set `public_network_access_enabled = false` and `default_action = "Deny"`. `subnet` sets `default_outbound_access_enabled = false` to prevent implicit internet egress. `virtual-machine` disables public IPs (`create_public_ip = false`).
- **Identity & Access**: `key-vault` uses Azure RBAC (`rbac_authorization_enabled = true`) instead of legacy vault access policies. `storage-account` disables Shared Key access (`shared_access_key_enabled = false`) and defaults to Microsoft Entra ID OAuth. `virtual-machine` enforces SSH key auth (`disable_password_authentication = true`) and provisions a System-Assigned Managed Identity.
- **Cryptography & Recovery**: TLS 1.2 minimum, infrastructure double encryption, Trusted Launch (`secure_boot_enabled`, `vtpm_enabled`), host encryption, Key Vault Purge Protection (90-day soft delete), and Storage blob versioning + 30-day soft delete.

### 2. Standalone Lifecycle Separation
- **AVM Upstream Standardization**: Every module in `modules/` wraps an official `Azure/avm-res-*` module (`parent_id` resource-ID hierarchy, AzAPI + AzureRM v4 compatibility, telemetry disabled by default and configurable via `enable_telemetry`).
- **Workload State Isolation**: [`build-scripts/`](../build-scripts) uses partial `backend "azurerm" {}` configuration with per-workload, per-environment state keys (`<workload>/nonprod/terraform.tfstate` and `<workload>/prod/terraform.tfstate`), keeping `.tfvars` cleanly separated under [`workloads/`](../workloads).

### 3. Shift-Left Validation & Guardrails
- **Input Validation**: `variables.tf` blocks enforce Azure regex naming rules, `cidrnetmask()` CIDR checks, SKU/enum constraints, and numeric retention bounds before `plan` even touches the Azure API.
- **Automated CI Gates**: Formatting (`terraform fmt`), schema validation (`terraform validate`), provider-aware linting (`tflint`), documentation drift (`terraform-docs`), and IaC security scanning (`trivy` + `checkov`) run on every pull request.

### 4. Standardized Resource Naming
All infrastructure stacks enforce the convention `azu-<res(max 4)>-<appname>-<location>-<env>-<index>` (for example `azu-snet-stest-eus2-nonprod-01`):

| Resource | Abbreviation (<= 4 chars) | Example (`app=stest`, `loc=eus2`, `env=nonprod`) |
| :--- | :--- | :--- |
| Resource Group | `rg` | `azu-rg-stest-eus2-nonprod-01` |
| Virtual Network | `vnet` | `azu-vnet-stest-eus2-nonprod-01` |
| Subnet | `snet` | `azu-snet-stest-eus2-nonprod-01` |
| Network Security Group | `nsg` | `azu-nsg-stest-eus2-nonprod-01` |
| Virtual Machine / NIC / Disk | `vm`, `nic`, `osdk`, `disk` | `azu-vm-stest-eus2-nonprod-01` |
| Private Endpoint / NIC / PSC | `pe`, `pnic`, `psc` | `azu-pe-stest-eus2-nonprod-01` |
| Key Vault (compact when > 24 chars) | `kv` | `azukvstesteus2nonprod01` |
| Storage Account (no hyphens, <= 24 chars) | `st` | `azuststesteus2nonprod01` |
