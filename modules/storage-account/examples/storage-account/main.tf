module "storage_account" {
  source = "../../"

  appname           = var.appname
  location          = var.location
  environment       = var.environment
  function          = var.function
  index             = var.index
  resource_group_id = var.resource_group_id
  tags              = var.tags
}
