variable "appname" {
  description = "Short application or workload name used in standardized subnet naming (e.g., stest, core)."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^[a-z0-9-]{2,12}$", var.appname))
    error_message = "appname must be 2-12 lowercase alphanumeric characters or hyphens."
  }
}

variable "location" {
  description = "Azure region of the parent Virtual Network (used to derive location_short when omitted)."
  type        = string
  nullable    = false
}

variable "location_short" {
  description = "Optional short region code (e.g., eus2, weu). Auto-derived from location when null."
  type        = string
  default     = null
}

variable "environment" {
  description = "Deployment environment ('nonprod' or 'prod') used in standardized naming."
  type        = string
  nullable    = false

  validation {
    condition     = contains(["nonprod", "prod"], var.environment)
    error_message = "environment must be either 'nonprod' or 'prod'."
  }
}

variable "index" {
  description = "Resource index used in standardized naming (e.g., 01, 02)."
  type        = string
  default     = "01"
  nullable    = false
}

variable "name" {
  description = "Optional explicit Subnet name override. Defaults to 'azu-snet-<appname>-<loc>-<env>-<index>'."
  type        = string
  default     = null

  validation {
    condition     = var.name == null || can(regex("^[a-zA-Z0-9][a-zA-Z0-9._-]{0,78}[a-zA-Z0-9_]$", var.name))
    error_message = "Subnet name must be 2-80 characters, start with a letter or number, and end with a letter, number, or underscore."
  }
}

variable "virtual_network_id" {
  description = "Resource ID of the parent Virtual Network."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+/providers/Microsoft.Network/virtualNetworks/[^/]+$", var.virtual_network_id))
    error_message = "virtual_network_id must be a valid Azure Virtual Network Resource ID."
  }
}

variable "address_prefixes" {
  description = "List of IPv4/IPv6 CIDR address prefixes assigned to the Subnet."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.address_prefixes) > 0 && alltrue([for cidr in var.address_prefixes : can(cidrnetmask(cidr))])
    error_message = "address_prefixes must contain at least one valid CIDR block (e.g., 10.0.1.0/24)."
  }
}

variable "service_endpoints" {
  description = "List of Azure Service Endpoints to enable on the Subnet (e.g., Microsoft.Storage, Microsoft.KeyVault)."
  type        = list(string)
  default     = []
  nullable    = false
}

variable "default_outbound_access_enabled" {
  description = "Enable Azure default outbound internet access on the Subnet. Disabled by default to enforce explicit egress via NAT Gateway or Azure Firewall."
  type        = bool
  default     = false
  nullable    = false
}

variable "private_endpoint_network_policies" {
  description = "Enable or disable network policies (NSG/UDR) for Private Endpoints in this Subnet ('Disabled', 'Enabled', 'NetworkSecurityGroupEnabled', or 'RouteTableEnabled')."
  type        = string
  default     = "Enabled"
  nullable    = false

  validation {
    condition     = contains(["Disabled", "Enabled", "NetworkSecurityGroupEnabled", "RouteTableEnabled"], var.private_endpoint_network_policies)
    error_message = "private_endpoint_network_policies must be 'Disabled', 'Enabled', 'NetworkSecurityGroupEnabled', or 'RouteTableEnabled'."
  }
}

variable "private_link_service_network_policies_enabled" {
  description = "Enable or disable network policies for Private Link Services in this Subnet."
  type        = bool
  default     = true
  nullable    = false
}

variable "delegations" {
  description = "Map of subnet delegations keyed by delegation name."
  type = map(object({
    name    = string
    actions = optional(list(string), [])
  }))
  default  = {}
  nullable = false
}

variable "network_security_group_id" {
  description = "Optional Network Security Group resource ID to associate with this Subnet."
  type        = string
  default     = null
}

variable "route_table_id" {
  description = "Optional Route Table resource ID to associate with this Subnet."
  type        = string
  default     = null
}

variable "nat_gateway_id" {
  description = "Optional NAT Gateway resource ID to associate with this Subnet."
  type        = string
  default     = null
}
