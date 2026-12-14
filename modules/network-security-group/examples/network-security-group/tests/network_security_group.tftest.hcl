run "default_apply" {
  command = apply

  assert {
    condition     = output.name != null
    error_message = "Expected network security group name output to be set."
  }

  assert {
    condition     = output.id != null
    error_message = "Expected network security group id output to be set."
  }

  assert {
    condition     = can(regex("^/subscriptions/", output.id))
    error_message = "Expected network security group id to be an Azure resource ID."
  }

  assert {
    condition     = can(regex("/providers/Microsoft\\.Network/networkSecurityGroups/[^/]+$", output.id))
    error_message = "Expected network security group id to include the networkSecurityGroups path segment."
  }

  assert {
    condition     = can(regex("^azu-nsg-", output.name))
    error_message = "Expected network security group name to follow the azu-nsg- naming pattern."
  }

  assert {
    condition     = output.tags["provisioned_by"] == "Terraform"
    error_message = "Expected mandatory provisioned_by tag to be set to Terraform."
  }
}
