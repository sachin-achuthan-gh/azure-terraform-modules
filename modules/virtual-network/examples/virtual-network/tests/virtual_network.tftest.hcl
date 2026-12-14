mock_provider "azapi" {}

run "valid_vnet_naming_and_tags" {
  command = plan

  variables {
    appname           = "stest"
    location          = "eastus2"
    environment       = "nonprod"
    function          = "networking"
    index             = "01"
    resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01"
    address_space     = ["10.30.0.0/16"]
  }

  assert {
    condition     = output.name == "azu-vnet-stest-eus2-nonprod-01" && output.tags["provisioned_by"] == "Terraform"
    error_message = "Expected VNet name 'azu-vnet-stest-eus2-nonprod-01' and mandatory tags."
  }
}

run "invalid_cidr_fails_validation" {
  command = plan

  module {
    source = "../.."
  }

  variables {
    appname           = "stest"
    location          = "eastus2"
    environment       = "nonprod"
    resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01"
    address_space     = ["not-a-cidr"]
  }

  expect_failures = [
    var.address_space
  ]
}
