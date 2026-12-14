run "default_apply" {
  command = apply

  assert {
    condition     = output.name != null
    error_message = "Expected resource group name output to be set."
  }

  assert {
    condition     = output.id != null
    error_message = "Expected resource group id output to be set."
  }

  assert {
    condition     = can(regex("^/subscriptions/", output.id))
    error_message = "Expected resource group id to be an Azure resource ID."
  }

  assert {
    condition     = can(regex("/resourceGroups/[^/]+$", output.id))
    error_message = "Expected resource group id to include the resourceGroups path segment."
  }

  assert {
    condition     = can(regex("^azu-rg-", output.name))
    error_message = "Expected resource group name to follow the azu-rg- naming pattern."
  }

  assert {
    condition     = output.tags["application"] == "stest" && output.tags["environment"] == "nonprod" && output.tags["function"] == "platform" && output.tags["provisioned_by"] == "Terraform"
    error_message = "Expected all mandatory tags (application, environment, function, provisioned_by) to be set."
  }
}
