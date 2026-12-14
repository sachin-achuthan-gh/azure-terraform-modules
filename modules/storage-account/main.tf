module "avm_storage_account" {
  source  = "Azure/avm-res-storage-storageaccount/azurerm"
  version = "~> 0.11"

  name                              = local.resource_name
  location                          = var.location
  parent_id                         = var.resource_group_id
  account_tier                      = var.account_tier
  account_replication_type          = var.account_replication_type
  account_kind                      = var.account_kind
  access_tier                       = var.access_tier
  https_traffic_only_enabled        = true
  min_tls_version                   = var.min_tls_version
  allow_nested_items_to_be_public   = var.allow_nested_items_to_be_public
  public_network_access_enabled     = var.public_network_access_enabled
  shared_access_key_enabled         = var.shared_access_key_enabled
  default_to_oauth_authentication   = var.default_to_oauth_authentication
  infrastructure_encryption_enabled = var.infrastructure_encryption_enabled
  cross_tenant_replication_enabled  = var.cross_tenant_replication_enabled
  blob_properties                   = local.blob_properties_config
  network_rules                     = local.network_rules_config
  managed_identities                = local.managed_identities_config
  containers                        = local.container_configs
  enable_telemetry                  = var.enable_telemetry
  tags                              = local.tags
}
