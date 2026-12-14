module "private_endpoint" {
  source = "../../"

  appname                        = var.appname
  location                       = var.location
  environment                    = var.environment
  function                       = var.function
  index                          = var.index
  resource_group_id              = var.resource_group_id
  subnet_id                      = var.subnet_id
  private_connection_resource_id = var.private_connection_resource_id
  subresource_names              = var.subresource_names
  tags                           = var.tags
}
