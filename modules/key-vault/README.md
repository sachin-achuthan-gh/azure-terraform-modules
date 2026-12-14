# Azure Key Vault Module (AVM-Backed)

Wraps the official Microsoft Azure Verified Module [`Azure/avm-res-keyvault-vault/azurerm`](https://registry.terraform.io/modules/Azure/avm-res-keyvault-vault/azurerm) with RBAC authorization, Purge Protection, 90-day soft-delete retention, and Zero-Trust network ACLs by default.

## Usage

```hcl
module "key_vault" {
  source = "../../modules/key-vault"

  appname           = "stest"
  location          = module.resource_group.location
  environment       = "nonprod"
  function          = "security"
  index             = "01"
  resource_group_id = module.resource_group.id

  role_assignments = {
    vm-secrets-reader = {
      role_definition_name = "Key Vault Secrets User"
      principal_id         = module.app_vm.identity_principal_id
    }
  }
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| :--- | :--- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.12.0 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | ~> 2.12 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.0 |

## Providers

| Name | Version |
| :--- | :--- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.0 |

## Modules

| Name | Source | Version |
| :--- | :--- | :--- |
| <a name="module_avm_key_vault"></a> [avm\_key\_vault](#module\_avm\_key\_vault) | Azure/avm-res-keyvault-vault/azurerm | ~> 0.13 |

## Resources

| Name | Type |
| :--- | :--- |
| [azurerm_client_config.current](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/client_config) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :--- |
| <a name="input_location"></a> [location](#input\_location) | Azure region where the Key Vault will be created. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Globally unique name of the Azure Key Vault (3-24 alphanumeric characters or hyphens). | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | Resource ID of the parent Resource Group containing the Key Vault. | `string` | n/a | yes |
| <a name="input_enable_telemetry"></a> [enable\_telemetry](#input\_enable\_telemetry) | Enable or disable AVM deployment telemetry. | `bool` | `false` | no |
| <a name="input_enabled_for_deployment"></a> [enabled\_for\_deployment](#input\_enabled\_for\_deployment) | Allow Azure Virtual Machines to retrieve certificates stored as secrets. | `bool` | `false` | no |
| <a name="input_enabled_for_disk_encryption"></a> [enabled\_for\_disk\_encryption](#input\_enabled\_for\_disk\_encryption) | Allow Azure Disk Encryption to retrieve secrets and unwrap keys. | `bool` | `false` | no |
| <a name="input_enabled_for_template_deployment"></a> [enabled\_for\_template\_deployment](#input\_enabled\_for\_template\_deployment) | Allow Azure Resource Manager to retrieve secrets during template deployment. | `bool` | `false` | no |
| <a name="input_network_acls"></a> [network\_acls](#input\_network\_acls) | Network ACL configuration restricting Key Vault access. | <pre>object({<br>    default_action             = optional(string, "Deny")<br>    bypass                     = optional(string, "AzureServices")<br>    ip_rules                   = optional(list(string), [])<br>    virtual_network_subnet_ids = optional(list(string), [])<br>  })</pre> | `{}` | no |
| <a name="input_public_network_access_enabled"></a> [public\_network\_access\_enabled](#input\_public\_network\_access\_enabled) | Enable public network access to the Key Vault. Disabled by default to enforce Private Endpoints. | `bool` | `false` | no |
| <a name="input_purge_protection_enabled"></a> [purge\_protection\_enabled](#input\_purge\_protection\_enabled) | Enable Purge Protection to guard against permanent key/secret deletion. | `bool` | `true` | no |
| <a name="input_rbac_authorization_enabled"></a> [rbac\_authorization\_enabled](#input\_rbac\_authorization\_enabled) | Use Azure RBAC for Key Vault data-plane authorization instead of legacy access policies. | `bool` | `true` | no |
| <a name="input_role_assignments"></a> [role\_assignments](#input\_role\_assignments) | Map of Azure RBAC role assignments scoped to this Key Vault. | <pre>map(object({<br>    role_definition_name = string<br>    principal_id         = string<br>    principal_type       = optional(string, "ServicePrincipal")<br>  }))</pre> | `{}` | no |
| <a name="input_sku_name"></a> [sku\_name](#input\_sku\_name) | SKU tier for the Key Vault ('standard' or 'premium'). | `string` | `"standard"` | no |
| <a name="input_soft_delete_retention_days"></a> [soft\_delete\_retention\_days](#input\_soft\_delete\_retention\_days) | Number of days deleted items are retained in soft-delete state (7-90). | `number` | `90` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the Key Vault. | `map(string)` | `{}` | no |
| <a name="input_tenant_id"></a> [tenant\_id](#input\_tenant\_id) | Microsoft Entra ID Tenant ID for the Key Vault. Defaults to the current client tenant when null. | `string` | `null` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| <a name="output_id"></a> [id](#output\_id) | Resource ID of the Azure Key Vault. |
| <a name="output_name"></a> [name](#output\_name) | Name of the Azure Key Vault. |
| <a name="output_vault_uri"></a> [vault\_uri](#output\_vault\_uri) | URI of the Azure Key Vault. |
<!-- END_TF_DOCS -->
