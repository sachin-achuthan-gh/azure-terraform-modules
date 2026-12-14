variable "appname" {
  description = "Short application name."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string
}

variable "index" {
  description = "Resource index."
  type        = string
  default     = "01"
}

variable "virtual_network_id" {
  description = "Parent Virtual Network Resource ID."
  type        = string
}

variable "address_prefixes" {
  description = "Subnet CIDR blocks."
  type        = list(string)
}
