mock_provider "azapi" {}

run "valid_subnet_naming" {
  command = plan

  variables {
    appname            = "stest"
    location           = "eastus2"
    environment        = "nonprod"
    index              = "01"
    virtual_network_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01/providers/Microsoft.Network/virtualNetworks/azu-vnet-stest-eus2-nonprod-01"
    address_prefixes   = ["10.30.1.0/24"]
  }

  assert {
    condition     = output.name == "azu-snet-stest-eus2-nonprod-01"
    error_message = "Expected subnet name 'azu-snet-stest-eus2-nonprod-01'."
  }
}

run "invalid_pe_policy_fails_validation" {
  command = plan

  module {
    source = "../.."
  }

  variables {
    appname                           = "stest"
    location                          = "eastus2"
    environment                       = "nonprod"
    virtual_network_id                = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01/providers/Microsoft.Network/virtualNetworks/azu-vnet-stest-eus2-nonprod-01"
    address_prefixes                  = ["10.30.1.0/24"]
    private_endpoint_network_policies = "InvalidPolicy"
  }

  expect_failures = [
    var.private_endpoint_network_policies
  ]
}
