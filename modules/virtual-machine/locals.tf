locals {
  location_map = {
    "eastus"        = "eus"
    "eastus2"       = "eus2"
    "westus"        = "wus"
    "westus2"       = "wus2"
    "westus3"       = "wus3"
    "centralus"     = "cus"
    "westeurope"    = "weu"
    "northeurope"   = "neu"
    "uksouth"       = "uks"
    "southeastasia" = "sea"
    "centralindia"  = "cin"
  }

  app_code      = replace(lower(var.appname), "/[^a-z0-9]/", "")
  location_code = coalesce(var.location_short, lookup(local.location_map, lower(replace(var.location, " ", "")), substr(lower(replace(var.location, " ", "")), 0, 4)))
  naming_suffix = "${local.app_code}-${local.location_code}-${var.environment}-${var.index}"

  resource_name = coalesce(var.name, "azu-vm-${local.naming_suffix}")
  os_disk_name  = coalesce(var.os_disk.name, "azu-osdk-${local.naming_suffix}")
  nic_name      = coalesce(var.network_interface_name, "azu-nic-${local.naming_suffix}")
  pip_name      = var.create_public_ip ? coalesce(var.public_ip_name, "azu-pip-${local.naming_suffix}") : null

  mandatory_tags = {
    application    = var.appname
    environment    = var.environment
    function       = var.function
    provisioned_by = "Terraform"
  }

  tags = merge(var.tags, local.mandatory_tags)

  managed_identities_config = var.enable_system_assigned_identity || length(var.user_assigned_identity_ids) > 0 ? {
    system_assigned            = var.enable_system_assigned_identity
    user_assigned_resource_ids = length(var.user_assigned_identity_ids) > 0 ? toset(var.user_assigned_identity_ids) : null
  } : null

  data_disk_configs = {
    for k, disk in var.data_disks : k => {
      name                   = coalesce(disk.name, length(var.data_disks) == 1 ? "azu-disk-${local.naming_suffix}" : "azu-disk-${local.naming_suffix}-${k}")
      lun                    = disk.lun
      disk_size_gb           = disk.disk_size_gb
      storage_account_type   = disk.storage_account_type
      caching                = disk.caching
      create_option          = "Empty"
      disk_encryption_set_id = disk.disk_encryption_set_id
    }
  }
}
