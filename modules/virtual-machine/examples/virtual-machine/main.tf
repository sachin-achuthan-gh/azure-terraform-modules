module "virtual_machine" {
  source = "../../"

  appname              = var.appname
  location             = var.location
  environment          = var.environment
  function             = var.function
  index                = var.index
  resource_group_name  = var.resource_group_name
  subnet_id            = var.subnet_id
  admin_ssh_public_key = var.admin_ssh_public_key
  tags                 = var.tags
}
