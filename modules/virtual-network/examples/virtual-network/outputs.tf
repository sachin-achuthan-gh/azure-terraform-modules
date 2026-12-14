output "id" {
  description = "Resource ID of the Virtual Network."
  value       = module.vnet.id
}

output "name" {
  description = "Name of the Virtual Network."
  value       = module.vnet.name
}

output "tags" {
  description = "Effective tags applied to the Virtual Network."
  value       = module.vnet.tags
}
