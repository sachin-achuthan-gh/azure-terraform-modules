output "id" {
  description = "Resource ID of the Network Security Group."
  value       = module.nsg.id
}

output "name" {
  description = "Name of the Network Security Group."
  value       = module.nsg.name
}

output "tags" {
  description = "Effective tags applied to the Network Security Group."
  value       = module.nsg.tags
}
