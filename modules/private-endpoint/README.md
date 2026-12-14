# Azure Private Endpoint Module (AVM-Backed)

Wraps the official Microsoft Azure Verified Module [`Azure/avm-res-network-privateendpoint/azurerm`](https://registry.terraform.io/modules/Azure/avm-res-network-privateendpoint/azurerm) with deterministic NIC/PSC naming and Private DNS Zone Group integration.

## Usage

```hcl
module "key_vault_pe" {
  source = "../../modules/private-endpoint"

  appname                        = "stest"
  location                       = module.resource_group.location
  environment                    = "nonprod"
  function                       = "networking"
  index                          = "01"
  resource_group_id              = module.resource_group.id
  subnet_id                      = module.endpoints_subnet.id
  private_connection_resource_id = module.key_vault.id
  subresource_names              = ["vault"]
  private_dns_zone_ids           = [module.kv_private_dns.resource_id]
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
| <a name="module_avm_private_endpoint"></a> [avm\_private\_endpoint](#module\_avm\_private\_endpoint) | Azure/avm-res-network-privateendpoint/azurerm | ~> 0.3 |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :--- |
| <a name="input_location"></a> [location](#input\_location) | Azure region where the Private Endpoint will be deployed. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Name of the Azure Private Endpoint. | `string` | n/a | yes |
| <a name="input_private_connection_resource_id"></a> [private\_connection\_resource\_id](#input\_private\_connection\_resource\_id) | Resource ID of the target Azure PaaS resource (e.g., Key Vault, Storage Account) to connect to. | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | Resource ID of the parent Resource Group containing the Private Endpoint. | `string` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | Resource ID of the Subnet where the Private Endpoint network interface will be placed. | `string` | n/a | yes |
| <a name="input_subresource_names"></a> [subresource\_names](#input\_subresource\_names) | List of subresource names on the target resource (e.g., ['blob'], ['vault']). | `list(string)` | n/a | yes |
| <a name="input_custom_network_interface_name"></a> [custom\_network\_interface\_name](#input\_custom\_network\_interface\_name) | Custom name for the Private Endpoint NIC. Defaults to 'azu-pnic-<suffix>'. | `string` | `null` | no |
| <a name="input_enable_telemetry"></a> [enable\_telemetry](#input\_enable\_telemetry) | Enable or disable AVM deployment telemetry. | `bool` | `false` | no |
| <a name="input_private_dns_zone_group_name"></a> [private\_dns\_zone\_group\_name](#input\_private\_dns\_zone\_group\_name) | Name of the Private DNS Zone Group when private\_dns\_zone\_ids is provided. | `string` | `"default"` | no |
| <a name="input_private_dns_zone_ids"></a> [private\_dns\_zone\_ids](#input\_private\_dns\_zone\_ids) | List of Private DNS Zone resource IDs to bind automatically to the Private Endpoint. | `list(string)` | `[]` | no |
| <a name="input_private_service_connection_name"></a> [private\_service\_connection\_name](#input\_private\_service\_connection\_name) | Custom name for the Private Service Connection. Defaults to 'azu-psc-<suffix>'. | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the Private Endpoint. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| <a name="output_id"></a> [id](#output\_id) | Resource ID of the Private Endpoint. |
| <a name="output_name"></a> [name](#output\_name) | Name of the Private Endpoint. |
| <a name="output_network_interface_ids"></a> [network\_interface\_ids](#output\_network\_interface\_ids) | Resource IDs of the network interfaces created for the Private Endpoint. |
| <a name="output_private_ip_addresses"></a> [private\_ip\_addresses](#output\_private\_ip\_addresses) | Private IP addresses assigned to the Private Endpoint. |
<!-- END_TF_DOCS -->
