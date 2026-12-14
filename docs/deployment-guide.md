# Deployment Guide

This guide covers bootstrapping remote Terraform state in Azure, authenticating CI/CD via passwordless OpenID Connect (OIDC), and promoting changes across `nonprod` and `prod` using a trunk-based `main` branch workflow.

---

## 1. Prerequisites

Ensure the following tools are installed locally:

- **Terraform** `>= 1.6.0`
- **Azure CLI** `>= 2.60.0` (`az login`)
- **TFLint** `>= 0.50.0` (for local linting)
- **terraform-docs** `>= 0.18.0` (when modifying module inputs/outputs)

Authenticate to your Azure subscription:

```bash
az login
az account set --subscription "<SUBSCRIPTION_ID>"
```

---

## 2. Bootstrap Remote State Storage

Each environment (`nonprod`, `prod`) uses a partial `backend "azurerm" {}` configuration so environment code remains DRY and secret-free. Provision a dedicated management Resource Group and Storage Account once per platform subscription:

```bash
LOCATION="eastus2"
STATE_RG="rg-tfstate-platform-eus2"
STATE_SA="sttfstateplatform001"
STATE_CONTAINER="tfstate"

az group create --name "$STATE_RG" --location "$LOCATION"

az storage account create \
  --name "$STATE_SA" \
  --resource-group "$STATE_RG" \
  --location "$LOCATION" \
  --sku Standard_ZRS \
  --min-tls-version TLS1_2 \
  --allow-blob-public-access false \
  --https-only true

az storage account blob-service-properties update \
  --account-name "$STATE_SA" \
  --resource-group "$STATE_RG" \
  --enable-versioning true \
  --enable-delete-retention true \
  --delete-retention-days 30

az storage container create \
  --name "$STATE_CONTAINER" \
  --account-name "$STATE_SA" \
  --auth-mode login
```

---

## 3. Passwordless CI/CD Authentication (GitHub OIDC)

Avoid storing long-lived `ARM_CLIENT_SECRET` credentials in GitHub Secrets. Use a Microsoft Entra ID App Registration or User-Assigned Managed Identity with a Federated Identity Credential:

1. Create an Entra ID App / Service Principal and grant `Contributor` + `User Access Administrator` (or `Role Based Access Control Administrator` for Key Vault RBAC role assignments) on the target Resource Group/Subscription, plus `Storage Blob Data Contributor` on the remote state container.
2. Add Federated Identity Credentials targeting your GitHub repository (`repo:<org>/azure-terraform-modules:ref:refs/heads/main`, `repo:<org>/azure-terraform-modules:pull_request`, `repo:<org>/azure-terraform-modules:environment:nonprod`, and `repo:<org>/azure-terraform-modules:environment:prod`).
3. Configure **Repository Secrets** (`Settings -> Secrets and variables -> Actions -> Secrets`):
   - `TF_VAR_ADMIN_SSH_PUBLIC_KEY` (required SSH public key for the VM)
   - `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, `AZURE_SUBSCRIPTION_ID` (accepted from either **Secrets** or **Variables**; Secrets recommended to mask IDs in logs)
4. Configure **Repository Variables** (`Settings -> Secrets and variables -> Actions -> Variables`) for reusable backend and tooling settings:
   - **Backend & Tooling**: `TF_STATE_RESOURCE_GROUP`, `TF_STATE_STORAGE_ACCOUNT`, `TF_STATE_CONTAINER`, plus optional `TF_STATE_KEY_PREFIX`, `TF_STATE_USE_AZUREAD_AUTH` (default `true`), `TF_WORKLOAD` (default `stest`), and `TERRAFORM_VERSION` (default `~> 1.16`)
   - **Optional Workload Overrides**: `TF_VAR_LOCATION`, `TF_VAR_LOCATION_SHORT`, `TF_VAR_TAGS`, `TF_VAR_UNIQUE_SUFFIX_NONPROD`, `TF_VAR_UNIQUE_SUFFIX_PROD` (when omitted, values come directly from `workloads/<workload>/<env>.tfvars`)
5. Create GitHub Environments `nonprod` and `prod` (`Settings -> Environments`) and add **Required reviewers** on `prod` (and optionally `nonprod`) so [`terraform-deploy.yml`](../.github/workflows/terraform-deploy.yml) promotes `nonprod` first and applies `prod` only upon manual approval.

---

## 4. Deploying a Workload

### Local Deployment via `build-scripts`

```bash
cd build-scripts
export TF_VAR_admin_ssh_public_key="$(cat ~/.ssh/id_ed25519.pub)"

terraform init -reconfigure \
  -backend-config="resource_group_name=azu-rg-tfstate-eus2-prod-01" \
  -backend-config="storage_account_name=azusttfstateeus2prod01" \
  -backend-config="container_name=tfstate" \
  -backend-config="key=stest/nonprod/terraform.tfstate" \
  -backend-config="use_azuread_auth=true"

terraform plan -var-file="../workloads/stest/nonprod.tfvars" -out=tfplan
terraform apply tfplan
```

### Promoting to Prod

1. Validate changes first against `workloads/<workload>/nonprod.tfvars`.
2. Merge your PR to `main` - [`terraform-deploy.yml`](../.github/workflows/terraform-deploy.yml) runs `build-scripts/` with `workloads/<workload>/nonprod.tfvars`, generates the `prod` plan from `workloads/<workload>/prod.tfvars`, and waits for manual approval on the `prod` GitHub Environment.
3. Note that `workloads/stest/prod.tfvars` applies a `CanNotDelete` Resource Group lock, zone-redundant storage (`ZRS`), and an availability-zoned VM with `Premium_LRS` disks.

---

## 5. Quick Validation Without Azure Credentials

You can run syntax, formatting, linting, and static security checks offline at any time:

```bash
terraform fmt -check -recursive
tflint --init && tflint --recursive
cd build-scripts && terraform init -backend=false && terraform validate
```

---

## 6. Troubleshooting

| Symptom | Likely Cause | Resolution |
| :--- | :--- | :--- |
| `StorageAccountAlreadyTaken` | Storage Account names must be globally unique across Azure | Change `unique_suffix` to a unique 3-5 char alphanumeric string |
| `VaultAlreadyExists` or soft-delete conflict | Previously deleted Key Vault with the same name is in soft-delete retention | Choose a new `unique_suffix` or recover/purge (if purge protection is off) via `az keyvault recover` |
| `EncryptionAtHost` subscription error | `Microsoft.Compute/EncryptionAtHost` feature is not registered on the subscription | Run `az feature register --namespace Microsoft.Compute --name EncryptionAtHost` or set `encryption_at_host_enabled = false` in nonprod |
| `403 AuthorizationPermissionMismatch` on state | Missing RBAC role on remote state Storage Account | Grant `Storage Blob Data Contributor` on the state container and pass `use_azuread_auth = true` |
