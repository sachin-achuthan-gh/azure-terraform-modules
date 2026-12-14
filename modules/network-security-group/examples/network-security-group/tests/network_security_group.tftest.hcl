mock_provider "azapi" {}

run "valid_nsg_naming_and_tags" {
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
    condition     = output.name == "azu-nsg-stest-eus2-nonprod-01" && output.tags["provisioned_by"] == "Terraform"
    error_message = "Expected NSG name 'azu-nsg-stest-eus2-nonprod-01' and mandatory tags."
  }
}

run "invalid_priority_fails_validation" {
  command = plan

  module {
    source = "../.."
  }

  variables {
    appname           = "stest"
    location          = "eastus2"
    environment       = "nonprod"
    resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01"
    security_rules = {
      bad-rule = {
        priority  = 50
        direction = "Inbound"
        access    = "Allow"
        protocol  = "Tcp"
      }
    }
  }

  expect_failures = [
    var.security_rules
  ]
}
