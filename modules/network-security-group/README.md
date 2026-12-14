# Azure Network Security Group Module (AVM-Backed)

Wraps the official Microsoft Azure Verified Module [`Azure/avm-res-network-networksecuritygroup/azurerm`](https://registry.terraform.io/modules/Azure/avm-res-network-networksecuritygroup/azurerm) with rule priority, direction, access, and protocol validation.

## Usage

```hcl
module "app_nsg" {
  source = "../../modules/network-security-group"

  appname           = "stest"
  location          = module.resource_group.location
  environment       = "nonprod"
  function          = "security"
  index             = "01"
  resource_group_id = module.resource_group.id

  security_rules = {
    allow-https-vnet = {
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "443"
      source_address_prefix      = "VirtualNetwork"
      destination_address_prefix = "VirtualNetwork"
      description                = "Allow internal HTTPS traffic inside the VNet."
    }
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
| <a name="module_avm_nsg"></a> [avm\_nsg](#module\_avm\_nsg) | Azure/avm-res-network-networksecuritygroup/azurerm | ~> 0.7 |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :--- |
| <a name="input_location"></a> [location](#input\_location) | Azure region where the Network Security Group will be deployed. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Name of the Network Security Group. | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | Resource ID of the parent Resource Group containing the Network Security Group. | `string` | n/a | yes |
| <a name="input_enable_telemetry"></a> [enable\_telemetry](#input\_enable\_telemetry) | Enable or disable AVM deployment telemetry. | `bool` | `false` | no |
| <a name="input_security_rules"></a> [security\_rules](#input\_security\_rules) | Map of security rules keyed by rule key. | <pre>map(object({<br>    name                         = optional(string)<br>    priority                     = number<br>    direction                    = string<br>    access                       = string<br>    protocol                     = string<br>    description                  = optional(string)<br>    source_port_range            = optional(string)<br>    source_port_ranges           = optional(set(string))<br>    destination_port_range       = optional(string)<br>    destination_port_ranges      = optional(set(string))<br>    source_address_prefix        = optional(string)<br>    source_address_prefixes      = optional(set(string))<br>    destination_address_prefix   = optional(string)<br>    destination_address_prefixes = optional(set(string))<br>  }))</pre> | `{}` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the Network Security Group. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| <a name="output_id"></a> [id](#output\_id) | Resource ID of the Network Security Group. |
| <a name="output_location"></a> [location](#output\_location) | Azure region of the Network Security Group. |
| <a name="output_name"></a> [name](#output\_name) | Name of the Network Security Group. |
| <a name="output_security_rules"></a> [security\_rules](#output\_security\_rules) | Map of security rules managed by the AVM Network Security Group module. |
<!-- END_TF_DOCS -->
