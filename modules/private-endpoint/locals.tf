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

  resource_name = coalesce(var.name, "azu-pe-${local.naming_suffix}")
  nic_name      = coalesce(var.custom_network_interface_name, "azu-pnic-${local.naming_suffix}")
  psc_name      = coalesce(var.private_service_connection_name, "azu-psc-${local.naming_suffix}")

  mandatory_tags = {
    application    = var.appname
    environment    = var.environment
    function       = var.function
    provisioned_by = "Terraform"
  }

  tags = merge(var.tags, local.mandatory_tags)
}
