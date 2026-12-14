output "id" {
  description = "Resource ID of the Key Vault."
  value       = module.key_vault.id
}

output "name" {
  description = "Name of the Key Vault."
  value       = module.key_vault.name
}

output "vault_uri" {
  description = "URI of the Key Vault."
  value       = module.key_vault.vault_uri
}

output "tags" {
  description = "Effective tags applied to the Key Vault."
  value       = module.key_vault.tags
}
