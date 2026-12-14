module "avm_virtual_machine" {
  source  = "Azure/avm-res-compute-virtualmachine/azurerm"
  version = "~> 0.22"

  name                       = local.resource_name
  location                   = var.location
  resource_group_name        = var.resource_group_name
  os_type                    = "Linux"
  sku_size                   = var.size
  zone                       = var.zone
  custom_data                = var.custom_data
  source_image_resource_id   = var.source_image_id
  source_image_reference     = var.source_image_id == null ? var.source_image_reference : null
  encryption_at_host_enabled = var.encryption_at_host_enabled
  secure_boot_enabled        = var.secure_boot_enabled
  vtpm_enabled               = var.vtpm_enabled
  patch_mode                 = var.patch_mode
  patch_assessment_mode      = var.patch_assessment_mode
  enable_telemetry           = var.enable_telemetry
  tags                       = local.tags

  account_credentials = {
    password_authentication_disabled = true
    admin_credentials = {
      username                           = var.admin_username
      ssh_keys                           = [var.admin_ssh_public_key]
      generate_admin_password_or_ssh_key = false
    }
  }

  os_disk = {
    name                   = local.os_disk_name
    caching                = var.os_disk.caching
    storage_account_type   = var.os_disk.storage_account_type
    disk_size_gb           = var.os_disk.disk_size_gb
    disk_encryption_set_id = var.os_disk.disk_encryption_set_id
  }

  network_interfaces = {
    primary = {
      name                           = local.nic_name
      accelerated_networking_enabled = var.accelerated_networking_enabled
      ip_forwarding_enabled          = var.ip_forwarding_enabled

      ip_configurations = {
        ipconfig1 = {
          name                          = "primary"
          private_ip_subnet_resource_id = var.subnet_id
          private_ip_address_allocation = var.private_ip_address != null ? "Static" : "Dynamic"
          private_ip_address            = var.private_ip_address
          create_public_ip_address      = var.create_public_ip
          public_ip_address_name        = local.pip_name
        }
      }
    }
  }

  managed_identities      = local.managed_identities_config
  data_disk_managed_disks = local.data_disk_configs
}
