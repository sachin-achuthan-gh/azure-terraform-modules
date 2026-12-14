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

  resource_name = coalesce(var.name, "azu-vnet-${local.naming_suffix}")

  mandatory_tags = {
    application    = var.appname
    environment    = var.environment
    function       = var.function
    provisioned_by = "Terraform"
  }

  tags = merge(var.tags, local.mandatory_tags)

  dns_servers_config = length(var.dns_servers) > 0 ? {
    dns_servers = var.dns_servers
  } : null

  ddos_config = var.ddos_protection_plan_id != null ? {
    id     = var.ddos_protection_plan_id
    enable = true
  } : null

  encryption_config = var.encryption_enforcement != null ? {
    enabled     = true
    enforcement = var.encryption_enforcement
  } : null
}
