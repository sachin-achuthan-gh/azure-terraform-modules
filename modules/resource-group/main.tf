module "avm_resource_group" {
  source  = "Azure/avm-res-resources-resourcegroup/azurerm"
  version = "~> 0.5"

  name               = local.resource_name
  location           = var.location
  enable_telemetry   = var.enable_telemetry
  ignore_tag_changes = var.ignore_tag_changes
  tags               = local.tags
  lock               = local.lock_config
}
