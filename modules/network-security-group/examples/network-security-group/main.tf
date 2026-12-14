module "nsg" {
  source = "../../"

  appname           = var.appname
  location          = var.location
  environment       = var.environment
  function          = var.function
  index             = var.index
  resource_group_id = var.resource_group_id
  tags              = var.tags

  security_rules = {
    allow-https-vnet = {
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "443"
      source_address_prefix      = "VirtualNetwork"
      destination_address_prefix = "VirtualNetwork"
      description                = "Allow internal HTTPS traffic."
    }
  }
}
