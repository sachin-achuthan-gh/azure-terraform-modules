output "id" {
  description = "Resource ID of the Azure Key Vault."
  value       = module.avm_key_vault.resource_id
}

output "name" {
  description = "Name of the Azure Key Vault."
  value       = local.resource_name
}

output "vault_uri" {
  description = "URI of the Azure Key Vault."
  value       = module.avm_key_vault.uri
}

output "tags" {
  description = "Effective tags applied to the Key Vault."
  value       = local.tags
}
