run "default_apply" {
  command = apply

  assert {
    condition     = output.name != null
    error_message = "Expected subnet name output to be set."
  }

  assert {
    condition     = output.id != null
    error_message = "Expected subnet id output to be set."
  }

  assert {
    condition     = can(regex("^/subscriptions/", output.id))
    error_message = "Expected subnet id to be an Azure resource ID."
  }

  assert {
    condition     = can(regex("/virtualNetworks/[^/]+/subnets/[^/]+$", output.id))
    error_message = "Expected subnet id to include virtual network and subnet path segments."
  }

  assert {
    condition     = can(regex("^azu-snet-", output.name))
    error_message = "Expected subnet name to follow the azu-snet- naming pattern."
  }
}
