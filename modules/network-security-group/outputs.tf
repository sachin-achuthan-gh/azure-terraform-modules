output "id" {
  description = "Resource ID of the Network Security Group."
  value       = module.avm_nsg.resource_id
}

output "name" {
  description = "Name of the Network Security Group."
  value       = local.resource_name
}

output "location" {
  description = "Azure region of the Network Security Group."
  value       = var.location
}

output "tags" {
  description = "Effective tags applied to the Network Security Group."
  value       = local.tags
}

output "resource" {
  description = "Full resource object returned by the AVM Network Security Group module."
  value       = module.avm_nsg.resource
}
