run "default_apply" {
  command = apply

  assert {
    condition     = output.name != null
    error_message = "Expected storage account name output to be set."
  }

  assert {
    condition     = output.id != null
    error_message = "Expected storage account id output to be set."
  }

  assert {
    condition     = can(regex("^/subscriptions/", output.id))
    error_message = "Expected storage account id to be an Azure resource ID."
  }

  assert {
    condition     = can(regex("/providers/Microsoft\\.Storage/storageAccounts/[^/]+$", output.id))
    error_message = "Expected storage account id to include the storageAccounts path segment."
  }

  assert {
    condition     = can(regex("^azust", output.name)) && length(output.name) <= 24
    error_message = "Expected storage account name to follow the azust compact naming pattern (<= 24 chars)."
  }

  assert {
    condition     = output.tags["provisioned_by"] == "Terraform"
    error_message = "Expected mandatory provisioned_by tag to be set to Terraform."
  }
}
