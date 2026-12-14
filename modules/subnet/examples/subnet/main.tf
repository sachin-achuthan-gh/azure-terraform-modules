module "subnet" {
  source = "../../"

  appname            = var.appname
  location           = var.location
  environment        = var.environment
  index              = var.index
  virtual_network_id = var.virtual_network_id
  address_prefixes   = var.address_prefixes
}
