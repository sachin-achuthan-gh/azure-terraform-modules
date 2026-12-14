module "avm_private_endpoint" {
  source  = "Azure/avm-res-network-privateendpoint/azurerm"
  version = "~> 0.3"

  name                            = local.resource_name
  location                        = var.location
  parent_id                       = var.resource_group_id
  subnet_resource_id              = var.subnet_id
  private_connection_resource_id  = var.private_connection_resource_id
  subresource_names               = toset(var.subresource_names)
  network_interface_name          = local.nic_name
  private_service_connection_name = local.psc_name
  private_dns_zone_group_name     = var.private_dns_zone_group_name
  private_dns_zone_resource_ids   = toset(var.private_dns_zone_ids)
  enable_telemetry                = var.enable_telemetry
  tags                            = local.tags
}
