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

  resource_name = coalesce(var.name, "azu-snet-${local.naming_suffix}")

  nsg_association = var.network_security_group_id != null ? {
    id = var.network_security_group_id
  } : null

  route_table_association = var.route_table_id != null ? {
    id = var.route_table_id
  } : null

  nat_gateway_association = var.nat_gateway_id != null ? {
    id = var.nat_gateway_id
  } : null

  subnet_delegations = length(var.delegations) > 0 ? [
    for k, d in var.delegations : {
      name = k
      service_delegation = {
        name    = d.name
        actions = d.actions
      }
    }
  ] : null
}
