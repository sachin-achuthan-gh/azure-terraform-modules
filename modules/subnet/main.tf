module "avm_subnet" {
  source  = "Azure/avm-res-network-virtualnetwork/azurerm//modules/subnet"
  version = "~> 0.23"

  name                                          = local.resource_name
  parent_id                                     = var.virtual_network_id
  address_prefixes                              = var.address_prefixes
  service_endpoints                             = length(var.service_endpoints) > 0 ? toset(var.service_endpoints) : null
  default_outbound_access_enabled               = var.default_outbound_access_enabled
  private_endpoint_network_policies             = var.private_endpoint_network_policies
  private_link_service_network_policies_enabled = var.private_link_service_network_policies_enabled
  network_security_group                        = local.nsg_association
  route_table                                   = local.route_table_association
  nat_gateway                                   = local.nat_gateway_association
  delegations                                   = local.subnet_delegations
}
