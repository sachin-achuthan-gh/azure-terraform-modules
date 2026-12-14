run "default_apply" {
  command = apply

  assert {
    condition     = output.name != null
    error_message = "Expected virtual machine name output to be set."
  }

  assert {
    condition     = output.id != null
    error_message = "Expected virtual machine id output to be set."
  }

  assert {
    condition     = can(regex("^/subscriptions/", output.id))
    error_message = "Expected virtual machine id to be an Azure resource ID."
  }

  assert {
    condition     = can(regex("/providers/Microsoft\\.Compute/virtualMachines/[^/]+$", output.id))
    error_message = "Expected virtual machine id to include the virtualMachines path segment."
  }

  assert {
    condition     = can(regex("^azu-vm-", output.name))
    error_message = "Expected virtual machine name to follow the azu-vm- naming pattern."
  }

  assert {
    condition     = output.tags["provisioned_by"] == "Terraform" && output.tags["function"] == "compute"
    error_message = "Expected mandatory tags (provisioned_by, function) to be set."
  }
}
