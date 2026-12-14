mock_provider "azurerm" {}
mock_provider "azapi" {}

run "valid_vm_naming_and_tags" {
  command = plan

  variables {
    appname              = "stest"
    location             = "eastus2"
    environment          = "nonprod"
    function             = "compute"
    index                = "01"
    resource_group_name  = "azu-rg-stest-eus2-nonprod-01"
    subnet_id            = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01/providers/Microsoft.Network/virtualNetworks/azu-vnet-stest-eus2-nonprod-01/subnets/azu-snet-stest-eus2-nonprod-01"
    admin_ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIExampleTestKey1234567890 test@example.com"
  }

  assert {
    condition     = output.name == "azu-vm-stest-eus2-nonprod-01" && output.tags["provisioned_by"] == "Terraform" && output.tags["function"] == "compute"
    error_message = "Expected VM name 'azu-vm-stest-eus2-nonprod-01' and mandatory tags."
  }
}

run "invalid_ssh_key_fails_validation" {
  command = plan

  module {
    source = "../.."
  }

  variables {
    appname              = "stest"
    location             = "eastus2"
    environment          = "nonprod"
    resource_group_name  = "azu-rg-stest-eus2-nonprod-01"
    subnet_id            = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/azu-rg-stest-eus2-nonprod-01/providers/Microsoft.Network/virtualNetworks/azu-vnet-stest-eus2-nonprod-01/subnets/azu-snet-stest-eus2-nonprod-01"
    admin_ssh_public_key = "not-a-valid-ssh-key"
  }

  expect_failures = [
    var.admin_ssh_public_key
  ]
}
