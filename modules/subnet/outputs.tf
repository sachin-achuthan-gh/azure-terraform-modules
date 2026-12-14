output "id" {
  description = "Resource ID of the Subnet."
  value       = module.avm_subnet.resource_id
}

output "name" {
  description = "Name of the Subnet."
  value       = local.resource_name
}

output "address_prefixes" {
  description = "CIDR address prefixes assigned to the Subnet."
  value       = var.address_prefixes
}
