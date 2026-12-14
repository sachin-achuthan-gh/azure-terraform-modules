output "id" {
  description = "Resource ID of the Private Endpoint."
  value       = module.avm_private_endpoint.resource_id
}

output "name" {
  description = "Name of the Private Endpoint."
  value       = local.resource_name
}

output "tags" {
  description = "Effective tags applied to the Private Endpoint."
  value       = local.tags
}

output "resource" {
  description = "Full resource object returned by the AVM Private Endpoint module."
  value       = module.avm_private_endpoint.resource
}
