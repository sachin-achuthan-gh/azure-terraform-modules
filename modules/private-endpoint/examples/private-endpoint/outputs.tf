output "id" {
  description = "Resource ID of the Private Endpoint."
  value       = module.private_endpoint.id
}

output "name" {
  description = "Name of the Private Endpoint."
  value       = module.private_endpoint.name
}

output "tags" {
  description = "Effective tags applied to the Private Endpoint."
  value       = module.private_endpoint.tags
}
