module "vnet" {
  source = "../../"

  appname           = var.appname
  location          = var.location
  environment       = var.environment
  function          = var.function
  index             = var.index
  resource_group_id = var.resource_group_id
  address_space     = var.address_space
  tags              = var.tags
}
