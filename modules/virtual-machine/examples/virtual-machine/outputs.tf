output "id" {
  description = "Resource ID of the Virtual Machine."
  value       = module.virtual_machine.id
}

output "name" {
  description = "Name of the Virtual Machine."
  value       = module.virtual_machine.name
}

output "identity_principal_id" {
  description = "Managed Identity Principal ID."
  value       = module.virtual_machine.identity_principal_id
}

output "tags" {
  description = "Effective tags applied to the Virtual Machine."
  value       = module.virtual_machine.tags
}
