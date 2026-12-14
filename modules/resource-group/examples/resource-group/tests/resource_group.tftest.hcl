mock_provider "azapi" {}

run "valid_resource_group_naming_and_tags" {
  command = plan

  variables {
    appname     = "stest"
    location    = "eastus2"
    environment = "nonprod"
    function    = "platform"
    index       = "01"
    lock_level  = "CanNotDelete"
  }

  assert {
    condition     = output.name == "azu-rg-stest-eus2-nonprod-01"
    error_message = "Expected RG name 'azu-rg-stest-eus2-nonprod-01'."
  }

  assert {
    condition     = output.tags["application"] == "stest" && output.tags["environment"] == "nonprod" && output.tags["function"] == "platform" && output.tags["provisioned_by"] == "Terraform"
    error_message = "Expected all mandatory tags (application, environment, function, provisioned_by) to be set."
  }
}

run "invalid_lock_level_fails_validation" {
  command = plan

  module {
    source = "../.."
  }

  variables {
    appname     = "stest"
    location    = "eastus2"
    environment = "nonprod"
    lock_level  = "InvalidLock"
  }

  expect_failures = [
    var.lock_level
  ]
}

run "invalid_environment_fails_validation" {
  command = plan

  module {
    source = "../.."
  }

  variables {
    appname     = "stest"
    location    = "eastus2"
    environment = "dev"
  }

  expect_failures = [
    var.environment
  ]
}
