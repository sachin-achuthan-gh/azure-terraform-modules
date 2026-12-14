mock_provider "azurerm" {}
mock_provider "azapi" {}

run "valid_key_vault_naming_and_tags" {
  command = plan

  variables {
    appname           = "stest"
    location          = "eastus2"
    environment       = "nonprod"
    function          = "security"
    index             = "01"
    resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01"
  }

  assert {
    condition     = output.name == "azukvstesteus2nonprod01" && length(output.name) <= 24 && output.tags["provisioned_by"] == "Terraform"
    error_message = "Expected compact Key Vault name 'azukvstesteus2nonprod01' (<= 24 chars) and mandatory tags."
  }
}

run "name_exceeding_24_chars_fails_validation" {
  command = plan

  module {
    source = "../.."
  }

  variables {
    appname           = "stest"
    location          = "eastus2"
    environment       = "nonprod"
    name              = "azu-kv-toolongappname-eus2-nonprod-01"
    resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01"
    tenant_id         = "11111111-1111-1111-1111-111111111111"
  }

  expect_failures = [
    var.name
  ]
}
