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
  description = "Azure region where the Virtual Network will be deployed."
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
  description = "Workload function/tier tag applied to the Virtual Network (e.g., networking)."
  type        = string
  default     = "networking"
  nullable    = false
}

variable "index" {
  description = "Resource index used in standardized naming (e.g., 01)."
  type        = string
  default     = "01"
  nullable    = false
}

variable "name" {
  description = "Optional explicit Virtual Network name override. Defaults to 'azu-vnet-<appname>-<loc>-<env>-<index>'."
  type        = string
  default     = null

  validation {
    condition     = var.name == null || can(regex("^[a-zA-Z0-9][a-zA-Z0-9._-]{0,62}[a-zA-Z0-9_]$", var.name))
    error_message = "Virtual Network name must be 2-64 characters, start with a letter or number, and end with a letter, number, or underscore."
  }
}

variable "resource_group_id" {
  description = "Resource ID of the parent Resource Group containing the Virtual Network."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be a valid Azure Resource Group ID."
  }
}

variable "address_space" {
  description = "Set of IPv4/IPv6 CIDR address spaces allocated to the Virtual Network."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.address_space) > 0 && alltrue([for cidr in var.address_space : can(cidrnetmask(cidr))])
    error_message = "address_space must contain at least one valid CIDR block (e.g., 10.0.0.0/16)."
  }
}

variable "dns_servers" {
  description = "List of custom DNS server IP addresses for the Virtual Network. Leave empty to use Azure-provided DNS."
  type        = list(string)
  default     = []
  nullable    = false
}

variable "bgp_community" {
  description = "Optional BGP community attribute associated with the Virtual Network (format: <ASN>:<value>)."
  type        = string
  default     = null
}

variable "flow_timeout_in_minutes" {
  description = "Flow timeout in minutes for the Virtual Network (between 4 and 30). Set to null to use the default."
  type        = number
  default     = null

  validation {
    condition     = var.flow_timeout_in_minutes == null || (var.flow_timeout_in_minutes >= 4 && var.flow_timeout_in_minutes <= 30)
    error_message = "flow_timeout_in_minutes must be null or between 4 and 30."
  }
}

variable "ddos_protection_plan_id" {
  description = "Resource ID of an Azure DDoS Protection Plan to attach to the Virtual Network."
  type        = string
  default     = null
}

variable "encryption_enforcement" {
  description = "Virtual Network encryption enforcement mode ('AllowUnencrypted' or 'DropUnencrypted'). Set to null to disable."
  type        = string
  default     = null

  validation {
    condition     = var.encryption_enforcement == null || contains(["AllowUnencrypted", "DropUnencrypted"], var.encryption_enforcement)
    error_message = "encryption_enforcement must be null, 'AllowUnencrypted', or 'DropUnencrypted'."
  }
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
