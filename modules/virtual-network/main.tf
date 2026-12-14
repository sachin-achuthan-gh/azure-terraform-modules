module "avm_virtual_network" {
  source  = "Azure/avm-res-network-virtualnetwork/azurerm"
  version = "~> 0.23"

  name                    = local.resource_name
  location                = var.location
  parent_id               = var.resource_group_id
  address_space           = var.address_space
  dns_servers             = local.dns_servers_config
  bgp_community           = var.bgp_community
  flow_timeout_in_minutes = var.flow_timeout_in_minutes
  ddos_protection_plan    = local.ddos_config
  encryption              = local.encryption_config
  enable_telemetry        = var.enable_telemetry
  tags                    = local.tags
}
