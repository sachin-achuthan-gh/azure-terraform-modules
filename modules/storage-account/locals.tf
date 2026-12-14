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
  index_code    = replace(lower(var.index), "/[^a-z0-9]/", "")

  # Storage Account names in Azure must be 3-24 lowercase alphanumeric chars (no hyphens).
  resource_name = coalesce(var.name, "azust${local.app_code}${local.location_code}${var.environment}${local.index_code}")

  mandatory_tags = {
    application    = var.appname
    environment    = var.environment
    function       = var.function
    provisioned_by = "Terraform"
  }

  tags = merge(var.tags, local.mandatory_tags)

  blob_properties_config = {
    versioning_enabled  = var.blob_versioning_enabled
    change_feed_enabled = var.blob_change_feed_enabled

    delete_retention_policy = {
      enabled = true
      days    = var.blob_delete_retention_days
    }

    container_delete_retention_policy = {
      enabled = true
      days    = var.container_delete_retention_days
    }
  }

  network_rules_config = {
    default_action             = var.network_rules.default_action
    bypass                     = toset(var.network_rules.bypass)
    ip_rules                   = toset(var.network_rules.ip_rules)
    virtual_network_subnet_ids = toset(var.network_rules.virtual_network_subnet_ids)
  }

  managed_identities_config = var.enable_system_assigned_identity || length(var.user_assigned_identity_ids) > 0 ? {
    system_assigned            = var.enable_system_assigned_identity
    user_assigned_resource_ids = length(var.user_assigned_identity_ids) > 0 ? toset(var.user_assigned_identity_ids) : null
  } : null

  container_configs = {
    for k, c in var.containers : k => {
      name          = k
      public_access = c.public_access
      metadata      = c.metadata
    }
  }
}
