# Azure Storage Account Module (AVM-Backed)

Wraps the official Microsoft Azure Verified Module [`Azure/avm-res-storage-storageaccount/azurerm`](https://registry.terraform.io/modules/Azure/avm-res-storage-storageaccount/azurerm) with Zero-Trust defaults (`TLS1_2`, `public_network_access_enabled = false`, `shared_access_key_enabled = false`, Entra ID OAuth, blob versioning, and soft-delete retention).

## Usage

```hcl
module "storage_account" {
  source = "../../modules/storage-account"

  appname           = "stest"
  location          = module.resource_group.location
  environment       = "nonprod"
  function          = "storage"
  index             = "01"
  resource_group_id = module.resource_group.id
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| :--- | :--- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.16.0 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | ~> 2.12 |

## Providers

No providers.

## Modules

| Name | Source | Version |
| :--- | :--- | :--- |
| <a name="module_avm_storage_account"></a> [avm\_storage\_account](#module\_avm\_storage\_account) | Azure/avm-res-storage-storageaccount/azurerm | ~> 0.11 |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :--- |
| <a name="input_location"></a> [location](#input\_location) | Azure region where the Storage Account will be created. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Globally unique name of the Storage Account (3-24 lowercase letters and numbers). | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | Resource ID of the parent Resource Group containing the Storage Account. | `string` | n/a | yes |
| <a name="input_access_tier"></a> [access\_tier](#input\_access\_tier) | Default access tier for BlobStorage/StorageV2 accounts ('Hot', 'Cool', or 'Cold'). | `string` | `"Hot"` | no |
| <a name="input_account_kind"></a> [account\_kind](#input\_account\_kind) | Storage Account kind ('StorageV2', 'BlobStorage', 'BlockBlobStorage', 'FileStorage'). | `string` | `"StorageV2"` | no |
| <a name="input_account_replication_type"></a> [account\_replication\_type](#input\_account\_replication\_type) | Replication strategy ('LRS', 'GRS', 'RAGRS', 'ZRS', 'GZRS', 'RAGZRS'). | `string` | `"GRS"` | no |
| <a name="input_account_tier"></a> [account\_tier](#input\_account\_tier) | Performance tier of the Storage Account ('Standard' or 'Premium'). | `string` | `"Standard"` | no |
| <a name="input_allow_nested_items_to_be_public"></a> [allow\_nested\_items\_to\_be\_public](#input\_allow\_nested\_items\_to\_be\_public) | Allow or disallow nested blobs/containers to be configured for anonymous public access. | `bool` | `false` | no |
| <a name="input_blob_change_feed_enabled"></a> [blob\_change\_feed\_enabled](#input\_blob\_change\_feed\_enabled) | Enable blob change feed logging for auditability. | `bool` | `false` | no |
| <a name="input_blob_delete_retention_days"></a> [blob\_delete\_retention\_days](#input\_blob\_delete\_retention\_days) | Number of days deleted blobs are retained for soft-delete recovery (1-365). | `number` | `30` | no |
| <a name="input_blob_versioning_enabled"></a> [blob\_versioning\_enabled](#input\_blob\_versioning\_enabled) | Enable automatic versioning for blobs. | `bool` | `true` | no |
| <a name="input_container_delete_retention_days"></a> [container\_delete\_retention\_days](#input\_container\_delete\_retention\_days) | Number of days deleted containers are retained for soft-delete recovery (1-365). | `number` | `30` | no |
| <a name="input_containers"></a> [containers](#input\_containers) | Map of Blob Containers to create inside the Storage Account. | <pre>map(object({<br>    public_access = optional(string, "None")<br>    metadata      = optional(map(string), {})<br>  }))</pre> | `{}` | no |
| <a name="input_cross_tenant_replication_enabled"></a> [cross\_tenant\_replication\_enabled](#input\_cross\_tenant\_replication\_enabled) | Allow object replication across different Microsoft Entra ID tenants. | `bool` | `false` | no |
| <a name="input_default_to_oauth_authentication"></a> [default\_to\_oauth\_authentication](#input\_default\_to\_oauth\_authentication) | Default to Microsoft Entra ID authorization in the Azure portal. | `bool` | `true` | no |
| <a name="input_enable_system_assigned_identity"></a> [enable\_system\_assigned\_identity](#input\_enable\_system\_assigned\_identity) | Enable a System-Assigned Managed Identity on the Storage Account. | `bool` | `true` | no |
| <a name="input_enable_telemetry"></a> [enable\_telemetry](#input\_enable\_telemetry) | Enable or disable AVM deployment telemetry. | `bool` | `false` | no |
| <a name="input_infrastructure_encryption_enabled"></a> [infrastructure\_encryption\_enabled](#input\_infrastructure\_encryption\_enabled) | Enable double encryption at rest at the Azure Storage infrastructure layer. | `bool` | `true` | no |
| <a name="input_min_tls_version"></a> [min\_tls\_version](#input\_min\_tls\_version) | Minimum TLS version permitted for incoming requests. Enforced to TLS1\_2 by default. | `string` | `"TLS1_2"` | no |
| <a name="input_network_rules"></a> [network\_rules](#input\_network\_rules) | Firewall network rules applied to the Storage Account. | <pre>object({<br>    default_action             = optional(string, "Deny")<br>    bypass                     = optional(list(string), ["AzureServices"])<br>    ip_rules                   = optional(list(string), [])<br>    virtual_network_subnet_ids = optional(list(string), [])<br>  })</pre> | `{}` | no |
| <a name="input_public_network_access_enabled"></a> [public\_network\_access\_enabled](#input\_public\_network\_access\_enabled) | Whether public network access is enabled. Disabled by default to enforce Private Endpoints. | `bool` | `false` | no |
| <a name="input_shared_access_key_enabled"></a> [shared\_access\_key\_enabled](#input\_shared\_access\_key\_enabled) | Enable Shared Key authorization. Disabled by default to enforce Microsoft Entra ID (OAuth) access. | `bool` | `false` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the Storage Account. | `map(string)` | `{}` | no |
| <a name="input_user_assigned_identity_ids"></a> [user\_assigned\_identity\_ids](#input\_user\_assigned\_identity\_ids) | List of User Assigned Managed Identity resource IDs to attach to the Storage Account. | `list(string)` | `[]` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| <a name="output_containers"></a> [containers](#output\_containers) | Map of provisioned Blob Containers from the AVM Storage Account module. |
| <a name="output_id"></a> [id](#output\_id) | Resource ID of the Storage Account. |
| <a name="output_name"></a> [name](#output\_name) | Name of the Storage Account. |
| <a name="output_primary_blob_endpoint"></a> [primary\_blob\_endpoint](#output\_primary\_blob\_endpoint) | Primary Blob service endpoint URL. |
<!-- END_TF_DOCS -->
