variable "appname" {
  description = "Short application or workload name used in naming and mandatory tags (e.g., stest, core)."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9]{2,8}$", var.appname))
    error_message = "appname must be 2-8 lowercase alphanumeric characters to keep Storage Account names within 24 characters."
  }
}

variable "location" {
  description = "Azure region where the Storage Account will be created."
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
  description = "Workload function/tier tag applied to the Storage Account (e.g., storage, data)."
  type        = string
  default     = "storage"
  nullable    = false
}

variable "index" {
  description = "Short alphanumeric index/suffix (2-4 chars, e.g., 01) for globally unique Storage Account names."
  type        = string
  default     = "01"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9]{2,4}$", var.index))
    error_message = "index must be 2-4 lowercase alphanumeric characters."
  }
}

variable "name" {
  description = "Optional explicit Storage Account name override (3-24 lowercase alphanumeric). Defaults to 'azust<appname><loc><env><index>'."
  type        = string
  default     = null

  validation {
    condition     = var.name == null || can(regex("^[a-z0-9]{3,24}$", var.name))
    error_message = "Storage Account name must be 3-24 characters and contain only lowercase letters and numbers."
  }
}

variable "resource_group_id" {
  description = "Resource ID of the parent Resource Group containing the Storage Account."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be a valid Azure Resource Group ID."
  }
}

variable "account_tier" {
  description = "Performance tier of the Storage Account ('Standard' or 'Premium')."
  type        = string
  default     = "Standard"
  nullable    = false

  validation {
    condition     = contains(["Standard", "Premium"], var.account_tier)
    error_message = "account_tier must be 'Standard' or 'Premium'."
  }
}

variable "account_replication_type" {
  description = "Replication strategy ('LRS', 'GRS', 'RAGRS', 'ZRS', 'GZRS', 'RAGZRS')."
  type        = string
  default     = "GRS"
  nullable    = false

  validation {
    condition     = contains(["LRS", "GRS", "RAGRS", "ZRS", "GZRS", "RAGZRS"], var.account_replication_type)
    error_message = "account_replication_type must be one of LRS, GRS, RAGRS, ZRS, GZRS, or RAGZRS."
  }
}

variable "account_kind" {
  description = "Storage Account kind ('StorageV2', 'BlobStorage', 'BlockBlobStorage', 'FileStorage')."
  type        = string
  default     = "StorageV2"
  nullable    = false

  validation {
    condition     = contains(["StorageV2", "BlobStorage", "BlockBlobStorage", "FileStorage"], var.account_kind)
    error_message = "account_kind must be 'StorageV2', 'BlobStorage', 'BlockBlobStorage', or 'FileStorage'."
  }
}

variable "access_tier" {
  description = "Default access tier for BlobStorage/StorageV2 accounts ('Hot', 'Cool', or 'Cold')."
  type        = string
  default     = "Hot"
  nullable    = false

  validation {
    condition     = contains(["Hot", "Cool", "Cold"], var.access_tier)
    error_message = "access_tier must be 'Hot', 'Cool', or 'Cold'."
  }
}

variable "min_tls_version" {
  description = "Minimum TLS version permitted for incoming requests. Enforced to TLS1_2 by default."
  type        = string
  default     = "TLS1_2"
  nullable    = false

  validation {
    condition     = contains(["TLS1_2"], var.min_tls_version)
    error_message = "min_tls_version must be 'TLS1_2'."
  }
}

variable "allow_nested_items_to_be_public" {
  description = "Allow or disallow nested blobs/containers to be configured for anonymous public access."
  type        = bool
  default     = false
  nullable    = false
}

variable "public_network_access_enabled" {
  description = "Whether public network access is enabled. Disabled by default to enforce Private Endpoints."
  type        = bool
  default     = false
  nullable    = false
}

variable "shared_access_key_enabled" {
  description = "Enable Shared Key authorization. Disabled by default to enforce Microsoft Entra ID (OAuth) access."
  type        = bool
  default     = false
  nullable    = false
}

variable "default_to_oauth_authentication" {
  description = "Default to Microsoft Entra ID authorization in the Azure portal."
  type        = bool
  default     = true
  nullable    = false
}

variable "infrastructure_encryption_enabled" {
  description = "Enable double encryption at rest at the Azure Storage infrastructure layer."
  type        = bool
  default     = true
  nullable    = false
}

variable "cross_tenant_replication_enabled" {
  description = "Allow object replication across different Microsoft Entra ID tenants."
  type        = bool
  default     = false
  nullable    = false
}

variable "blob_versioning_enabled" {
  description = "Enable automatic versioning for blobs."
  type        = bool
  default     = true
  nullable    = false
}

variable "blob_change_feed_enabled" {
  description = "Enable blob change feed logging for auditability."
  type        = bool
  default     = false
  nullable    = false
}

variable "blob_delete_retention_days" {
  description = "Number of days deleted blobs are retained for soft-delete recovery (1-365)."
  type        = number
  default     = 30
  nullable    = false

  validation {
    condition     = var.blob_delete_retention_days >= 1 && var.blob_delete_retention_days <= 365
    error_message = "blob_delete_retention_days must be between 1 and 365."
  }
}

variable "container_delete_retention_days" {
  description = "Number of days deleted containers are retained for soft-delete recovery (1-365)."
  type        = number
  default     = 30
  nullable    = false

  validation {
    condition     = var.container_delete_retention_days >= 1 && var.container_delete_retention_days <= 365
    error_message = "container_delete_retention_days must be between 1 and 365."
  }
}

variable "network_rules" {
  description = "Firewall network rules applied to the Storage Account."
  type = object({
    default_action             = optional(string, "Deny")
    bypass                     = optional(list(string), ["AzureServices"])
    ip_rules                   = optional(list(string), [])
    virtual_network_subnet_ids = optional(list(string), [])
  })
  default  = {}
  nullable = false
}

variable "enable_system_assigned_identity" {
  description = "Enable a System-Assigned Managed Identity on the Storage Account."
  type        = bool
  default     = true
  nullable    = false
}

variable "user_assigned_identity_ids" {
  description = "List of User Assigned Managed Identity resource IDs to attach to the Storage Account."
  type        = list(string)
  default     = []
  nullable    = false
}

variable "containers" {
  description = "Map of Blob Containers to create inside the Storage Account."
  type = map(object({
    public_access = optional(string, "None")
    metadata      = optional(map(string), {})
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
