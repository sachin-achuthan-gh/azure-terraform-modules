output "id" {
  description = "Resource ID of the Storage Account."
  value       = module.avm_storage_account.resource_id
}

output "name" {
  description = "Name of the Storage Account."
  value       = local.resource_name
}

output "primary_blob_endpoint" {
  description = "Primary Blob service endpoint URL."
  value       = try(module.avm_storage_account.resource.properties.primaryEndpoints.blob, null)
}

output "containers" {
  description = "Map of provisioned Blob Containers from the AVM Storage Account module."
  value       = module.avm_storage_account.containers
}

output "tags" {
  description = "Effective tags applied to the Storage Account."
  value       = local.tags
}
