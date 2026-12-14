output "id" {
  description = "Resource ID of the Resource Group."
  value       = module.resource_group.id
}

output "name" {
  description = "Name of the Resource Group."
  value       = module.resource_group.name
}

output "tags" {
  description = "Effective tags applied to the Resource Group."
  value       = module.resource_group.tags
}
