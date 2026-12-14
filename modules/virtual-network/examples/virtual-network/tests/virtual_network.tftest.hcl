run "default_apply" {
  command = apply

  assert {
    condition     = output.name != null
    error_message = "Expected virtual network name output to be set."
  }

  assert {
    condition     = output.id != null
    error_message = "Expected virtual network id output to be set."
  }

  assert {
    condition     = can(regex("^/subscriptions/", output.id))
    error_message = "Expected virtual network id to be an Azure resource ID."
  }

  assert {
    condition     = can(regex("/providers/Microsoft\\.Network/virtualNetworks/[^/]+$", output.id))
    error_message = "Expected virtual network id to include the virtualNetworks path segment."
  }

  assert {
    condition     = can(regex("^azu-vnet-", output.name))
    error_message = "Expected virtual network name to follow the azu-vnet- naming pattern."
  }

  assert {
    condition     = output.tags["provisioned_by"] == "Terraform"
    error_message = "Expected mandatory provisioned_by tag to be set to Terraform."
  }
}
