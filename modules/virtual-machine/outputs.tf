output "id" {
  description = "Resource ID of the Virtual Machine."
  value       = module.avm_virtual_machine.resource_id
}

output "name" {
  description = "Name of the Virtual Machine."
  value       = local.resource_name
}

output "network_interface_id" {
  description = "Resource ID of the primary network interface."
  value       = try(module.avm_virtual_machine.network_interfaces["primary"].id, null)
}

output "identity_principal_id" {
  description = "System-assigned Managed Identity Principal ID, if enabled."
  value       = module.avm_virtual_machine.system_assigned_mi_principal_id
}

output "data_disk_ids" {
  description = "Map of data disk keys to their Managed Disk resource IDs."
  value       = { for k, disk in module.avm_virtual_machine.data_disk_managed_disks : k => disk.id }
}

output "tags" {
  description = "Effective tags applied to the Virtual Machine."
  value       = local.tags
}
