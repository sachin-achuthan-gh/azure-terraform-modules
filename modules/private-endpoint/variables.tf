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
  description = "Azure region where the Private Endpoint will be deployed."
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
  description = "Workload function/tier tag applied to the Private Endpoint (e.g., networking)."
  type        = string
  default     = "networking"
  nullable    = false
}

variable "index" {
  description = "Resource index used in standardized naming (e.g., 01, 02)."
  type        = string
  default     = "01"
  nullable    = false
}

variable "name" {
  description = "Optional explicit Private Endpoint name override. Defaults to 'azu-pe-<appname>-<loc>-<env>-<index>'."
  type        = string
  default     = null

  validation {
    condition     = var.name == null || can(regex("^[a-zA-Z0-9][a-zA-Z0-9._-]{0,78}[a-zA-Z0-9_]$", var.name))
    error_message = "Private Endpoint name must be 2-80 characters, start with a letter or number, and end with a letter, number, or underscore."
  }
}

variable "resource_group_id" {
  description = "Resource ID of the parent Resource Group containing the Private Endpoint."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be a valid Azure Resource Group ID."
  }
}

variable "subnet_id" {
  description = "Resource ID of the Subnet where the Private Endpoint network interface will be placed."
  type        = string
  nullable    = false
}

variable "private_connection_resource_id" {
  description = "Resource ID of the target Azure PaaS resource (e.g., Key Vault, Storage Account) to connect to."
  type        = string
  nullable    = false
}

variable "subresource_names" {
  description = "List of subresource names on the target resource (e.g., ['blob'], ['vault'])."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.subresource_names) > 0
    error_message = "subresource_names must contain at least one subresource name."
  }
}

variable "private_service_connection_name" {
  description = "Custom name for the Private Service Connection. Defaults to 'azu-psc-<appname>-<loc>-<env>-<index>'."
  type        = string
  default     = null
}

variable "custom_network_interface_name" {
  description = "Custom name for the Private Endpoint NIC. Defaults to 'azu-pnic-<appname>-<loc>-<env>-<index>'."
  type        = string
  default     = null
}

variable "private_dns_zone_group_name" {
  description = "Name of the Private DNS Zone Group when private_dns_zone_ids is provided."
  type        = string
  default     = "default"
  nullable    = false
}

variable "private_dns_zone_ids" {
  description = "List of Private DNS Zone resource IDs to bind automatically to the Private Endpoint."
  type        = list(string)
  default     = []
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
