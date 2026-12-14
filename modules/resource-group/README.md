# Azure Resource Group Module (AVM-Backed)

Wraps the official Microsoft Azure Verified Module [`Azure/avm-res-resources-resourcegroup/azurerm`](https://registry.terraform.io/modules/Azure/avm-res-resources-resourcegroup/azurerm) with standardized naming validation and optional `CanNotDelete` / `ReadOnly` management locks.

## Usage

```hcl
module "resource_group" {
  source = "../../modules/resource-group"

  appname     = "stest"
  location    = "eastus2"
  environment = "prod"
  function    = "platform"
  index       = "01"
  lock_level  = "CanNotDelete"

  tags = {
    cost_center = "cc-1001"
  }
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
| <a name="module_avm_resource_group"></a> [avm\_resource\_group](#module\_avm\_resource\_group) | Azure/avm-res-resources-resourcegroup/azurerm | ~> 0.5 |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :--- |
| <a name="input_location"></a> [location](#input\_location) | Azure region where the Resource Group will be created (e.g., eastus2, westeurope). | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Name of the Azure Resource Group. Must be 1-90 characters and follow Azure naming rules. | `string` | n/a | yes |
| <a name="input_enable_telemetry"></a> [enable\_telemetry](#input\_enable\_telemetry) | Enable or disable AVM deployment telemetry. | `bool` | `false` | no |
| <a name="input_ignore_tag_changes"></a> [ignore\_tag\_changes](#input\_ignore\_tag\_changes) | Whether to ignore changes to tags after Resource Group creation. | `bool` | `false` | no |
| <a name="input_lock_level"></a> [lock\_level](#input\_lock\_level) | Optional management lock level to apply to the Resource Group ('CanNotDelete' or 'ReadOnly'). Set to null to disable. | `string` | `null` | no |
| <a name="input_lock_name"></a> [lock\_name](#input\_lock\_name) | Custom name for the management lock. Defaults to '<rg-name>-<lock-level>-lock' when omitted. | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the Resource Group. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| <a name="output_id"></a> [id](#output\_id) | Resource ID of the created Azure Resource Group. |
| <a name="output_location"></a> [location](#output\_location) | Azure region of the created Resource Group. |
| <a name="output_name"></a> [name](#output\_name) | Name of the created Azure Resource Group. |
<!-- END_TF_DOCS -->
