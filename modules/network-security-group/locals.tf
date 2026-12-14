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

  resource_name = coalesce(var.name, "azu-nsg-${local.naming_suffix}")

  mandatory_tags = {
    application    = var.appname
    environment    = var.environment
    function       = var.function
    provisioned_by = "Terraform"
  }

  tags = merge(var.tags, local.mandatory_tags)

  formatted_rules = {
    for k, rule in var.security_rules : k => {
      name                         = coalesce(rule.name, k)
      priority                     = rule.priority
      direction                    = rule.direction
      access                       = rule.access
      protocol                     = rule.protocol
      description                  = rule.description
      source_port_range            = rule.source_port_range
      source_port_ranges           = rule.source_port_ranges
      destination_port_range       = rule.destination_port_range
      destination_port_ranges      = rule.destination_port_ranges
      source_address_prefix        = rule.source_address_prefix
      source_address_prefixes      = rule.source_address_prefixes
      destination_address_prefix   = rule.destination_address_prefix
      destination_address_prefixes = rule.destination_address_prefixes
    }
  }
}
