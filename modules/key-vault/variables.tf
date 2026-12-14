variable "appname" {
  description = "Short application or workload name used in naming and mandatory tags (e.g., stest, core)."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9]{2,8}$", var.appname))
    error_message = "appname must be 2-8 lowercase alphanumeric characters to keep Key Vault names within Azure's 24-character limit."
  }
}

variable "location" {
  description = "Azure region where the Key Vault will be created."
  type        = string
  nullable    = false
}

variable "location_short" {
  description = "Optional short region code (e.g., eus2, weu). Auto-derived from location when null."
  type        = string
  default     = null
}

variable "environment" {
  description = "Deployment environment ('nonprod' or 'prod') used in naming and mandatory tags."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["nonprod", "prod"], var.environment)
    error_message = "environment must be either 'nonprod' or 'prod'."
  }
}

variable "function" {
  description = "Workload function/tier tag applied to the Key Vault (e.g., security, secrets)."
  type        = string
  default     = "security"
  nullable    = false
}

variable "index" {
  description = "Short alphanumeric index/suffix (2-4 chars, e.g., 01) for globally unique Key Vault names."
  type        = string
  default     = "01"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9]{2,4}$", var.index))
    error_message = "index must be 2-4 lowercase alphanumeric characters."
  }
}

variable "name" {
  description = "Optional explicit Key Vault name override (3-24 chars). Defaults to 'azu-kv-<appname>-<loc>-<env>-<index>'."
  type        = string
  default     = null

  validation {
    condition     = var.name == null || can(regex("^[a-zA-Z][a-zA-Z0-9-]{1,22}[a-zA-Z0-9]$", var.name))
    error_message = "Key Vault name must be 3-24 characters, start with a letter, end with a letter or digit, and contain only letters, digits, or hyphens."
  }
}

variable "resource_group_id" {
  description = "Resource ID of the parent Resource Group containing the Key Vault."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be a valid Azure Resource Group ID."
  }
}

variable "tenant_id" {
  description = "Microsoft Entra ID Tenant ID for the Key Vault. Defaults to the current client tenant when null."
  type        = string
  default     = null
}

variable "sku_name" {
  description = "SKU tier for the Key Vault ('standard' or 'premium')."
  type        = string
  default     = "standard"
  nullable    = false

  validation {
    condition     = contains(["standard", "premium"], var.sku_name)
    error_message = "sku_name must be 'standard' or 'premium'."
  }
}

variable "rbac_authorization_enabled" {
  description = "Use Azure RBAC for Key Vault data-plane authorization instead of legacy access policies."
  type        = bool
  default     = true
  nullable    = false
}

variable "purge_protection_enabled" {
  description = "Enable Purge Protection to guard against permanent key/secret deletion."
  type        = bool
  default     = true
  nullable    = false
}

variable "soft_delete_retention_days" {
  description = "Number of days deleted items are retained in soft-delete state (7-90)."
  type        = number
  default     = 90
  nullable    = false

  validation {
    condition     = var.soft_delete_retention_days >= 7 && var.soft_delete_retention_days <= 90
    error_message = "soft_delete_retention_days must be between 7 and 90."
  }
}

variable "public_network_access_enabled" {
  description = "Enable public network access to the Key Vault. Disabled by default to enforce Private Endpoints."
  type        = bool
  default     = false
  nullable    = false
}

variable "enabled_for_deployment" {
  description = "Allow Azure Virtual Machines to retrieve certificates stored as secrets."
  type        = bool
  default     = false
  nullable    = false
}

variable "enabled_for_disk_encryption" {
  description = "Allow Azure Disk Encryption to retrieve secrets and unwrap keys."
  type        = bool
  default     = false
  nullable    = false
}

variable "enabled_for_template_deployment" {
  description = "Allow Azure Resource Manager to retrieve secrets during template deployment."
  type        = bool
  default     = false
  nullable    = false
}

variable "network_acls" {
  description = "Network ACL configuration restricting Key Vault access."
  type = object({
    default_action             = optional(string, "Deny")
    bypass                     = optional(string, "AzureServices")
    ip_rules                   = optional(list(string), [])
    virtual_network_subnet_ids = optional(list(string), [])
  })
  default  = {}
  nullable = false
}

variable "role_assignments" {
  description = "Map of Azure RBAC role assignments scoped to this Key Vault."
  type = map(object({
    role_definition_name = string
    principal_id         = string
    principal_type       = optional(string, "ServicePrincipal")
  }))
  default  = {}
  nullable = false
}

variable "enable_telemetry" {
  description = "Enable or disable AVM deployment telemetry."
  type        = bool
  default     = false
  nullable    = false
}

variable "tags" {
  description = "Additional tags merged with mandatory governance tags (application, environment, function, provisioned_by)."
  type        = map(string)
  default     = {}
  nullable    = false
}
