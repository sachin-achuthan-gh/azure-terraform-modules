run "default_apply" {
  command = apply

  assert {
    condition     = output.name != null
    error_message = "Expected private endpoint name output to be set."
  }

  assert {
    condition     = output.id != null
    error_message = "Expected private endpoint id output to be set."
  }

  assert {
    condition     = can(regex("^/subscriptions/", output.id))
    error_message = "Expected private endpoint id to be an Azure resource ID."
  }

  assert {
    condition     = can(regex("/providers/Microsoft\\.Network/privateEndpoints/[^/]+$", output.id))
    error_message = "Expected private endpoint id to include the privateEndpoints path segment."
  }

  assert {
    condition     = can(regex("^azu-pe-", output.name))
    error_message = "Expected private endpoint name to follow the azu-pe- naming pattern."
  }

  assert {
    condition     = output.tags["provisioned_by"] == "Terraform" && output.tags["application"] == "stest"
    error_message = "Expected mandatory tags (provisioned_by, application) to be set."
  }
}
