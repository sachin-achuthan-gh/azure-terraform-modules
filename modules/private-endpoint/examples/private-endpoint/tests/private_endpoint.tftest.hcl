mock_provider "azapi" {}

run "valid_private_endpoint_naming_and_tags" {
  command = plan

  variables {
    appname                        = "stest"
    location                       = "eastus2"
    environment                    = "nonprod"
    function                       = "networking"
    index                          = "01"
    resource_group_id              = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01"
    subnet_id                      = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01/providers/Microsoft.Network/virtualNetworks/azu-vnet-stest-eus2-nonprod-01/subnets/azu-snet-stest-eus2-nonprod-02"
    private_connection_resource_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01/providers/Microsoft.Storage/storageAccounts/azuststesteus2nonprod01"
    subresource_names              = ["blob"]
  }

  assert {
    condition     = output.name == "azu-pe-stest-eus2-nonprod-01" && output.tags["provisioned_by"] == "Terraform" && output.tags["application"] == "stest"
    error_message = "Expected PE name 'azu-pe-stest-eus2-nonprod-01' and mandatory tags."
  }
}

run "empty_subresource_names_fails_validation" {
  command = plan

  module {
    source = "../.."
  }

  variables {
    appname                        = "stest"
    location                       = "eastus2"
    environment                    = "nonprod"
    resource_group_id              = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01"
    subnet_id                      = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01/providers/Microsoft.Network/virtualNetworks/azu-vnet-stest-eus2-nonprod-01/subnets/azu-snet-stest-eus2-nonprod-02"
    private_connection_resource_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01/providers/Microsoft.Storage/storageAccounts/azuststesteus2nonprod01"
    subresource_names              = []
  }

  expect_failures = [
    var.subresource_names
  ]
}
