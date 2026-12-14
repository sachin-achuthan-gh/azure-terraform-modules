# Azure Virtual Machine Module (AVM-Backed)

Wraps the official Microsoft Azure Verified Module [`Azure/avm-res-compute-virtualmachine/azurerm`](https://registry.terraform.io/modules/Azure/avm-res-compute-virtualmachine/azurerm) with SSH-only authentication, Trusted Launch, host encryption, System-Assigned Managed Identity, and private-first networking.

## Usage

```hcl
module "app_vm" {
  source = "../../modules/virtual-machine"

  appname              = "stest"
  location             = module.resource_group.location
  environment          = "nonprod"
  function             = "compute"
  index                = "01"
  resource_group_name  = module.resource_group.name
  subnet_id            = module.app_subnet.id
  admin_ssh_public_key = var.admin_ssh_public_key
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

No providers.

## Modules

| Name | Source | Version |
| :--- | :--- | :--- |
| <a name="module_avm_virtual_machine"></a> [avm\_virtual\_machine](#module\_avm\_virtual\_machine) | Azure/avm-res-compute-virtualmachine/azurerm | ~> 0.22 |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
| :--- | :--- | :--- | :--- | :--- |
| <a name="input_admin_ssh_public_key"></a> [admin\_ssh\_public\_key](#input\_admin\_ssh\_public\_key) | OpenSSH public key used to authenticate the admin user. | `string` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | Azure region where the Virtual Machine and associated resources will be deployed. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Name of the Azure Linux Virtual Machine. | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Name of the Resource Group containing the Virtual Machine. | `string` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | Resource ID of the Subnet where the Virtual Machine NIC will be attached. | `string` | n/a | yes |
| <a name="input_accelerated_networking_enabled"></a> [accelerated\_networking\_enabled](#input\_accelerated\_networking\_enabled) | Enable Azure Accelerated Networking on the VM network interface. | `bool` | `false` | no |
| <a name="input_admin_username"></a> [admin\_username](#input\_admin\_username) | Administrator SSH username for the Linux Virtual Machine. | `string` | `"azureuser"` | no |
| <a name="input_create_public_ip"></a> [create\_public\_ip](#input\_create\_public\_ip) | Whether to provision and attach a Standard Static Public IP. Disabled by default for private-first security. | `bool` | `false` | no |
| <a name="input_custom_data"></a> [custom\_data](#input\_custom\_data) | Optional Base64-encoded cloud-init or custom script passed to the VM at boot. | `string` | `null` | no |
| <a name="input_data_disks"></a> [data\_disks](#input\_data\_disks) | Map of additional managed data disks to create and attach to the VM. | <pre>map(object({<br>    name                   = optional(string)<br>    lun                    = number<br>    disk_size_gb           = number<br>    storage_account_type   = optional(string, "StandardSSD_LRS")<br>    caching                = optional(string, "ReadOnly")<br>    disk_encryption_set_id = optional(string)<br>  }))</pre> | `{}` | no |
| <a name="input_enable_system_assigned_identity"></a> [enable\_system\_assigned\_identity](#input\_enable\_system\_assigned\_identity) | Enable a System-Assigned Managed Identity on the Virtual Machine. | `bool` | `true` | no |
| <a name="input_enable_telemetry"></a> [enable\_telemetry](#input\_enable\_telemetry) | Enable or disable AVM deployment telemetry. | `bool` | `false` | no |
| <a name="input_encryption_at_host_enabled"></a> [encryption\_at\_host\_enabled](#input\_encryption\_at\_host\_enabled) | Enable end-to-end encryption at host for VM temp disks and caches. | `bool` | `true` | no |
| <a name="input_ip_forwarding_enabled"></a> [ip\_forwarding\_enabled](#input\_ip\_forwarding\_enabled) | Enable IP forwarding on the VM network interface. | `bool` | `false` | no |
| <a name="input_network_interface_name"></a> [network\_interface\_name](#input\_network\_interface\_name) | Optional custom name for the primary network interface. Defaults to 'azu-nic-<suffix>'. | `string` | `null` | no |
| <a name="input_os_disk"></a> [os\_disk](#input\_os\_disk) | Configuration for the OS managed disk. | <pre>object({<br>    name                   = optional(string)<br>    caching                = optional(string, "ReadWrite")<br>    storage_account_type   = optional(string, "StandardSSD_LRS")<br>    disk_size_gb           = optional(number, 64)<br>    disk_encryption_set_id = optional(string)<br>  })</pre> | `{}` | no |
| <a name="input_patch_assessment_mode"></a> [patch\_assessment\_mode](#input\_patch\_assessment\_mode) | OS patch assessment mode ('ImageDefault' or 'AutomaticByPlatform'). | `string` | `"AutomaticByPlatform"` | no |
| <a name="input_patch_mode"></a> [patch\_mode](#input\_patch\_mode) | OS patching mode ('ImageDefault' or 'AutomaticByPlatform'). | `string` | `"AutomaticByPlatform"` | no |
| <a name="input_private_ip_address"></a> [private\_ip\_address](#input\_private\_ip\_address) | Optional static private IP address for the VM NIC. Uses Dynamic allocation when null. | `string` | `null` | no |
| <a name="input_public_ip_name"></a> [public\_ip\_name](#input\_public\_ip\_name) | Optional custom name for the Public IP when create\_public\_ip is true. Defaults to 'azu-pip-<suffix>'. | `string` | `null` | no |
| <a name="input_secure_boot_enabled"></a> [secure\_boot\_enabled](#input\_secure\_boot\_enabled) | Enable UEFI Secure Boot (requires Trusted Launch / Gen2 compatible image and SKU). | `bool` | `true` | no |
| <a name="input_size"></a> [size](#input\_size) | Azure VM SKU size (e.g., Standard\_D2s\_v5). | `string` | `"Standard_D2s_v5"` | no |
| <a name="input_source_image_id"></a> [source\_image\_id](#input\_source\_image\_id) | Optional custom Shared Image Gallery or Managed Image ID. Overrides source\_image\_reference when set. | `string` | `null` | no |
| <a name="input_source_image_reference"></a> [source\_image\_reference](#input\_source\_image\_reference) | Marketplace image reference used when source\_image\_id is null. | <pre>object({<br>    publisher = string<br>    offer     = string<br>    sku       = string<br>    version   = string<br>  })</pre> | <pre>{<br>  "offer": "ubuntu-24_04-lts",<br>  "publisher": "Canonical",<br>  "sku": "server",<br>  "version": "latest"<br>}</pre> | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the Virtual Machine and related resources. | `map(string)` | `{}` | no |
| <a name="input_user_assigned_identity_ids"></a> [user\_assigned\_identity\_ids](#input\_user\_assigned\_identity\_ids) | List of User Assigned Managed Identity resource IDs to attach to the Virtual Machine. | `list(string)` | `[]` | no |
| <a name="input_vtpm_enabled"></a> [vtpm\_enabled](#input\_vtpm\_enabled) | Enable virtual Trusted Platform Module (vTPM) for Trusted Launch attestation. | `bool` | `true` | no |
| <a name="input_zone"></a> [zone](#input\_zone) | Optional Availability Zone ('1', '2', or '3') for the VM, managed disks, and optional public IP. | `string` | `null` | no |

## Outputs

| Name | Description |
| :--- | :--- |
| <a name="output_data_disk_ids"></a> [data\_disk\_ids](#output\_data\_disk\_ids) | Map of data disk keys to their Managed Disk resource IDs. |
| <a name="output_id"></a> [id](#output\_id) | Resource ID of the Virtual Machine. |
| <a name="output_identity_principal_id"></a> [identity\_principal\_id](#output\_identity\_principal\_id) | System-assigned Managed Identity Principal ID, if enabled. |
| <a name="output_name"></a> [name](#output\_name) | Name of the Virtual Machine. |
| <a name="output_network_interface_id"></a> [network\_interface\_id](#output\_network\_interface\_id) | Resource ID of the primary network interface. |
<!-- END_TF_DOCS -->
