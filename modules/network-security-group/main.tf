module "avm_nsg" {
  source  = "Azure/avm-res-network-networksecuritygroup/azurerm"
  version = "~> 0.7"

  name             = local.resource_name
  location         = var.location
  parent_id        = var.resource_group_id
  enable_telemetry = var.enable_telemetry
  tags             = local.tags
  security_rules   = local.formatted_rules
}
