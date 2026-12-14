variable "appname" {
  description = "Short application or workload name used in naming and mandatory tags (e.g., stest, core)."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9-]{2,12}$", var.appname))
    error_message = "appname must be 2-12 lowercase alphanumeric characters or hyphens."
  }
}

variable "location" {
  description = "Azure region where the Resource Group will be created (e.g., eastus2, westeurope)."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.location)) > 0
    error_message = "Location must be a non-empty Azure region string."
  }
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
  description = "Workload function/tier tag applied to the Resource Group (e.g., platform, networking, security)."
  type        = string
  default     = "platform"
  nullable    = false
}

variable "index" {
  description = "Two-digit or alphanumeric resource index used in standardized naming (e.g., 01)."
  type        = string
  default     = "01"
  nullable    = false
}

variable "name" {
  description = "Optional explicit Resource Group name override. Defaults to 'azu-rg-<appname>-<loc>-<env>-<index>'."
  type        = string
  default     = null

  validation {
    condition     = var.name == null || can(regex("^[a-zA-Z0-9._()-]{1,89}[a-zA-Z0-9_()]$", var.name))
    error_message = "Resource Group name must be 1-90 characters and cannot end with a period."
  }
}

variable "lock_level" {
  description = "Optional management lock level to apply to the Resource Group ('CanNotDelete' or 'ReadOnly'). Set to null to disable."
  type        = string
  default     = null

  validation {
    condition     = var.lock_level == null || contains(["CanNotDelete", "ReadOnly"], var.lock_level)
    error_message = "lock_level must be null, 'CanNotDelete', or 'ReadOnly'."
  }
}

variable "lock_name" {
  description = "Custom name for the management lock. Defaults to 'azu-lock-<appname>-<loc>-<env>-<index>' when omitted."
  type        = string
  default     = null
}

variable "ignore_tag_changes" {
  description = "Whether to ignore changes to tags after Resource Group creation."
  type        = bool
  default     = false
  nullable    = false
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
