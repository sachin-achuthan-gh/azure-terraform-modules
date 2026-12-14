# Azure Virtual Network Module (AVM-Backed)

Wraps the official Microsoft Azure Verified Module [`Azure/avm-res-network-virtualnetwork/azurerm`](https://registry.terraform.io/modules/Azure/avm-res-network-virtualnetwork/azurerm) with CIDR validation, custom DNS, DDoS Protection Plan support, and VNet encryption.

## Usage

```hcl
module "virtual_network" {
  source = "../../modules/virtual-network"

  appname                = "stest"
  location               = module.resource_group.location
  environment            = "nonprod"
  function               = "networking"
  index                  = "01"
  resource_group_id      = module.resource_group.id
  address_space          = ["10.30.0.0/16"]
  encryption_enforcement = "AllowUnencrypted"
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| :--- | :--- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.12.0 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | ~> 2.12 |

## Providers

No providers.

## Modules

| Name | Source | Version |
| :--- | :--- | :--- |
| <a name="module_avm_virtual_network"></a> [avm\_virtual\_network](#module\_avm\_virtual\_network) | Azure/avm-res-network-virtualnetwork/azurerm | ~> 0.23 |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :--- |
| <a name="input_address_space"></a> [address\_space](#input\_address\_space) | Set of IPv4/IPv6 CIDR address spaces allocated to the Virtual Network. | `list(string)` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | Azure region where the Virtual Network will be deployed. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Name of the Azure Virtual Network. | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | Resource ID of the parent Resource Group containing the Virtual Network. | `string` | n/a | yes |
| <a name="input_bgp_community"></a> [bgp\_community](#input\_bgp\_community) | Optional BGP community attribute associated with the Virtual Network (format: <ASN>:<value>). | `string` | `null` | no |
| <a name="input_ddos_protection_plan_id"></a> [ddos\_protection\_plan\_id](#input\_ddos\_protection\_plan\_id) | Resource ID of an Azure DDoS Protection Plan to attach to the Virtual Network. | `string` | `null` | no |
| <a name="input_dns_servers"></a> [dns\_servers](#input\_dns\_servers) | List of custom DNS server IP addresses for the Virtual Network. Leave empty to use Azure-provided DNS. | `list(string)` | `[]` | no |
| <a name="input_enable_telemetry"></a> [enable\_telemetry](#input\_enable\_telemetry) | Enable or disable AVM deployment telemetry. | `bool` | `false` | no |
| <a name="input_encryption_enforcement"></a> [encryption\_enforcement](#input\_encryption\_enforcement) | Virtual Network encryption enforcement mode ('AllowUnencrypted' or 'DropUnencrypted'). Set to null to disable. | `string` | `null` | no |
| <a name="input_flow_timeout_in_minutes"></a> [flow\_timeout\_in\_minutes](#input\_flow\_timeout\_in\_minutes) | Flow timeout in minutes for the Virtual Network (between 4 and 30). Set to null to use the default. | `number` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the Virtual Network. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| <a name="output_address_space"></a> [address\_space](#output\_address\_space) | CIDR address space assigned to the Virtual Network. |
| <a name="output_id"></a> [id](#output\_id) | Resource ID of the Virtual Network. |
| <a name="output_location"></a> [location](#output\_location) | Azure region of the Virtual Network. |
| <a name="output_name"></a> [name](#output\_name) | Name of the Virtual Network. |
<!-- END_TF_DOCS -->
