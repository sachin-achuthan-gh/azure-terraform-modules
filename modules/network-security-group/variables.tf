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
  description = "Azure region where the Network Security Group will be deployed."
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
  description = "Workload function/tier tag applied to the Network Security Group (e.g., networking, security)."
  type        = string
  default     = "security"
  nullable    = false
}

variable "index" {
  description = "Resource index used in standardized naming (e.g., 01)."
  type        = string
  default     = "01"
  nullable    = false
}

variable "name" {
  description = "Optional explicit NSG name override. Defaults to 'azu-nsg-<appname>-<loc>-<env>-<index>'."
  type        = string
  default     = null

  validation {
    condition     = var.name == null || can(regex("^[a-zA-Z0-9][a-zA-Z0-9._-]{0,78}[a-zA-Z0-9_]$", var.name))
    error_message = "NSG name must be 2-80 characters, start with a letter or number, and end with a letter, number, or underscore."
  }
}

variable "resource_group_id" {
  description = "Resource ID of the parent Resource Group containing the Network Security Group."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be a valid Azure Resource Group ID."
  }
}

variable "security_rules" {
  description = "Map of security rules keyed by rule key."
  type = map(object({
    name                         = optional(string)
    priority                     = number
    direction                    = string
    access                       = string
    protocol                     = string
    description                  = optional(string)
    source_port_range            = optional(string)
    source_port_ranges           = optional(set(string))
    destination_port_range       = optional(string)
    destination_port_ranges      = optional(set(string))
    source_address_prefix        = optional(string)
    source_address_prefixes      = optional(set(string))
    destination_address_prefix   = optional(string)
    destination_address_prefixes = optional(set(string))
  }))
  default  = {}
  nullable = false

  validation {
    condition = alltrue([
      for rule in values(var.security_rules) :
      rule.priority >= 100 && rule.priority <= 4096
    ])
    error_message = "Each security rule priority must be between 100 and 4096."
  }

  validation {
    condition = alltrue([
      for rule in values(var.security_rules) :
      contains(["Inbound", "Outbound"], rule.direction) &&
      contains(["Allow", "Deny"], rule.access) &&
      contains(["Tcp", "Udp", "Icmp", "Esp", "Ah", "*"], rule.protocol)
    ])
    error_message = "Rule direction must be 'Inbound'/'Outbound', access must be 'Allow'/'Deny', and protocol must be 'Tcp', 'Udp', 'Icmp', 'Esp', 'Ah', or '*'."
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
