output "id" {
  description = "Resource ID of the created Azure Resource Group."
  value       = module.avm_resource_group.resource_id
}

output "name" {
  description = "Name of the created Azure Resource Group."
  value       = local.resource_name
}

output "location" {
  description = "Azure region of the created Resource Group."
  value       = module.avm_resource_group.location
}

output "tags" {
  description = "Effective tags applied to the Resource Group including mandatory tags."
  value       = local.tags
}
