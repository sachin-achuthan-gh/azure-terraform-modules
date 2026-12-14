# Azure Subnet Module (AVM-Backed)

Wraps the official Microsoft Azure Verified Module [`Azure/avm-res-network-virtualnetwork/azurerm//modules/subnet`](https://registry.terraform.io/modules/Azure/avm-res-network-virtualnetwork/azurerm) with Zero-Trust outbound defaults (`default_outbound_access_enabled = false`), service delegations, and NSG/Route Table/NAT Gateway associations.

## Usage

```hcl
module "workload_subnet" {
  source = "../../modules/subnet"

  appname                   = "stest"
  location                  = module.resource_group.location
  environment               = "nonprod"
  index                     = "01"
  virtual_network_id        = module.virtual_network.id
  address_prefixes          = ["10.30.1.0/24"]
  network_security_group_id = module.app_nsg.id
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
| <a name="module_avm_subnet"></a> [avm\_subnet](#module\_avm\_subnet) | Azure/avm-res-network-virtualnetwork/azurerm//modules/subnet | ~> 0.23 |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :--- |
| <a name="input_address_prefixes"></a> [address\_prefixes](#input\_address\_prefixes) | List of IPv4/IPv6 CIDR address prefixes assigned to the Subnet. | `list(string)` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Name of the Subnet within the Virtual Network. | `string` | n/a | yes |
| <a name="input_virtual_network_id"></a> [virtual\_network\_id](#input\_virtual\_network\_id) | Resource ID of the parent Virtual Network. | `string` | n/a | yes |
| <a name="input_default_outbound_access_enabled"></a> [default\_outbound\_access\_enabled](#input\_default\_outbound\_access\_enabled) | Enable Azure default outbound internet access on the Subnet. Disabled by default to enforce explicit egress via NAT Gateway or Azure Firewall. | `bool` | `false` | no |
| <a name="input_delegations"></a> [delegations](#input\_delegations) | Map of subnet delegations keyed by delegation name. | <pre>map(object({<br>    name    = string<br>    actions = optional(list(string), [])<br>  }))</pre> | `{}` | no |
| <a name="input_nat_gateway_id"></a> [nat\_gateway\_id](#input\_nat\_gateway\_id) | Optional NAT Gateway resource ID to associate with this Subnet. | `string` | `null` | no |
| <a name="input_network_security_group_id"></a> [network\_security\_group\_id](#input\_network\_security\_group\_id) | Optional Network Security Group resource ID to associate with this Subnet. | `string` | `null` | no |
| <a name="input_private_endpoint_network_policies"></a> [private\_endpoint\_network\_policies](#input\_private\_endpoint\_network\_policies) | Enable or disable network policies (NSG/UDR) for Private Endpoints in this Subnet ('Disabled', 'Enabled', 'NetworkSecurityGroupEnabled', or 'RouteTableEnabled'). | `string` | `"Enabled"` | no |
| <a name="input_private_link_service_network_policies_enabled"></a> [private\_link\_service\_network\_policies\_enabled](#input\_private\_link\_service\_network\_policies\_enabled) | Enable or disable network policies for Private Link Services in this Subnet. | `bool` | `true` | no |
| <a name="input_route_table_id"></a> [route\_table\_id](#input\_route\_table\_id) | Optional Route Table resource ID to associate with this Subnet. | `string` | `null` | no |
| <a name="input_service_endpoints"></a> [service\_endpoints](#input\_service\_endpoints) | List of Azure Service Endpoints to enable on the Subnet (e.g., Microsoft.Storage, Microsoft.KeyVault). | `list(string)` | `[]` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| <a name="output_address_prefixes"></a> [address\_prefixes](#output\_address\_prefixes) | CIDR address prefixes assigned to the Subnet. |
| <a name="output_id"></a> [id](#output\_id) | Resource ID of the Subnet. |
| <a name="output_name"></a> [name](#output\_name) | Name of the Subnet. |
<!-- END_TF_DOCS -->
