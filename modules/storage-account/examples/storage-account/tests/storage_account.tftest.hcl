mock_provider "azapi" {}

run "valid_storage_account_naming_and_tags" {
  command = plan

  variables {
    appname           = "stest"
    location          = "eastus2"
    environment       = "nonprod"
    function          = "storage"
    index             = "01"
    resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01"
  }

  assert {
    condition     = output.name == "azuststesteus2nonprod01" && output.tags["provisioned_by"] == "Terraform"
    error_message = "Expected Storage Account name 'azuststesteus2nonprod01' and mandatory tags."
  }
}

run "invalid_storage_name_with_hyphens_fails" {
  command = plan

  module {
    source = "../.."
  }

  variables {
    appname           = "stest"
    location          = "eastus2"
    environment       = "nonprod"
    name              = "azu-st-invalid"
    resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01"
  }

  expect_failures = [
    var.name
  ]
}
