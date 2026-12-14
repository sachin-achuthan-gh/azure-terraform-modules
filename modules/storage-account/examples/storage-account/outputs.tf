output "id" {
  description = "Resource ID of the Storage Account."
  value       = module.storage_account.id
}

output "name" {
  description = "Name of the Storage Account."
  value       = module.storage_account.name
}

output "tags" {
  description = "Effective tags applied to the Storage Account."
  value       = module.storage_account.tags
}
