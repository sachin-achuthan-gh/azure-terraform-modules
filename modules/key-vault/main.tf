module "avm_key_vault" {
  source  = "Azure/avm-res-keyvault-vault/azurerm"
  version = "~> 0.13"

  name                            = local.resource_name
  location                        = var.location
  parent_id                       = var.resource_group_id
  tenant_id                       = local.resolved_tenant_id
  sku_name                        = var.sku_name
  legacy_access_policies_enabled  = !var.rbac_authorization_enabled
  purge_protection_enabled        = var.purge_protection_enabled
  soft_delete_retention_days      = var.soft_delete_retention_days
  public_network_access_enabled   = var.public_network_access_enabled
  enabled_for_deployment          = var.enabled_for_deployment
  enabled_for_disk_encryption     = var.enabled_for_disk_encryption
  enabled_for_template_deployment = var.enabled_for_template_deployment
  network_acls                    = local.network_acls_config
  role_assignments                = local.role_assignment_configs
  enable_telemetry                = var.enable_telemetry
  tags                            = local.tags
}
