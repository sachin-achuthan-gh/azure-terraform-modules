output "id" {
  description = "Resource ID of the Virtual Network."
  value       = module.avm_virtual_network.resource_id
}

output "name" {
  description = "Name of the Virtual Network."
  value       = local.resource_name
}

output "location" {
  description = "Azure region of the Virtual Network."
  value       = var.location
}

output "address_space" {
  description = "CIDR address space assigned to the Virtual Network."
  value       = var.address_space
}

output "tags" {
  description = "Effective tags applied to the Virtual Network."
  value       = local.tags
}
