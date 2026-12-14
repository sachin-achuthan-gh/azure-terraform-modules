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
  naming_suffix = "${local.app_code}-${local.location_code}-${var.environment}-${var.index}"

  default_kv_name = "azu-kv-${local.naming_suffix}"
  compact_kv_name = "azukv${local.app_code}${local.location_code}${var.environment}${local.index_code}"
  resource_name   = coalesce(var.name, length(local.default_kv_name) <= 24 ? local.default_kv_name : local.compact_kv_name)

  mandatory_tags = {
    application    = var.appname
    environment    = var.environment
    function       = var.function
    provisioned_by = "Terraform"
  }

  tags = merge(var.tags, local.mandatory_tags)

  resolved_tenant_id = coalesce(var.tenant_id, data.azurerm_client_config.current.tenant_id)

  network_acls_config = {
    default_action             = var.network_acls.default_action
    bypass                     = var.network_acls.bypass
    ip_rules                   = toset(var.network_acls.ip_rules)
    virtual_network_subnet_ids = toset(var.network_acls.virtual_network_subnet_ids)
  }

  role_assignment_configs = {
    for k, ra in var.role_assignments : k => {
      role_definition_id_or_name = ra.role_definition_name
      principal_id               = ra.principal_id
      principal_type             = ra.principal_type
    }
  }
}
