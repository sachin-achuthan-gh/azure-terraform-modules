run "default_apply" {
  command = apply

  assert {
    condition     = output.name != null
    error_message = "Expected key vault name output to be set."
  }

  assert {
    condition     = output.id != null
    error_message = "Expected key vault id output to be set."
  }

  assert {
    condition     = output.vault_uri != null
    error_message = "Expected key vault URI output to be set."
  }

  assert {
    condition     = can(regex("^/subscriptions/", output.id))
    error_message = "Expected key vault id to be an Azure resource ID."
  }

  assert {
    condition     = can(regex("/providers/Microsoft\\.KeyVault/vaults/[^/]+$", output.id))
    error_message = "Expected key vault id to include the vaults path segment."
  }

  assert {
    condition     = can(regex("^azukv", output.name)) && length(output.name) <= 24
    error_message = "Expected key vault name to follow the azukv compact naming pattern (<= 24 chars)."
  }

  assert {
    condition     = output.tags["provisioned_by"] == "Terraform"
    error_message = "Expected mandatory provisioned_by tag to be set to Terraform."
  }
}
