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

output "private_ip_addresses" {
  description = "Private IP addresses assigned to the Private Endpoint."
  value       = module.avm_private_endpoint.private_ip_addresses
}

output "network_interface_ids" {
  description = "Resource IDs of the network interfaces created for the Private Endpoint."
  value       = module.avm_private_endpoint.network_interface_ids
}
