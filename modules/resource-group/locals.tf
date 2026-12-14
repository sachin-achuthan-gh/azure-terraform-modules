locals {
  location_map = {
    "eastus"         = "eus"
    "eastus2"        = "eus2"
    "westus"         = "wus"
    "westus2"        = "wus2"
    "westus3"        = "wus3"
    "centralus"      = "cus"
    "northcentralus" = "ncus"
    "southcentralus" = "scus"
    "westeurope"     = "weu"
    "northeurope"    = "neu"
    "uksouth"        = "uks"
    "ukwest"         = "ukw"
    "southeastasia"  = "sea"
    "eastasia"       = "ea"
    "australiaeast"  = "aue"
    "canadacentral"  = "cac"
    "centralindia"   = "cin"
  }

  app_code      = replace(lower(var.appname), "/[^a-z0-9]/", "")
  location_code = coalesce(var.location_short, lookup(local.location_map, lower(replace(var.location, " ", "")), substr(lower(replace(var.location, " ", "")), 0, 4)))
  naming_suffix = "${local.app_code}-${local.location_code}-${var.environment}-${var.index}"

  resource_name = coalesce(var.name, "azu-rg-${local.naming_suffix}")

  mandatory_tags = {
    application    = var.appname
    environment    = var.environment
    function       = var.function
    provisioned_by = "Terraform"
  }

  tags = merge(var.tags, local.mandatory_tags)

  lock_config = var.lock_level != null ? {
    kind = var.lock_level
    name = coalesce(var.lock_name, "azu-lock-${local.naming_suffix}")
  } : null
}
