module "resource_group" {
  source = "../../"

  appname     = var.appname
  location    = var.location
  environment = var.environment
  function    = var.function
  index       = var.index
  lock_level  = var.lock_level
  tags        = var.tags
}
