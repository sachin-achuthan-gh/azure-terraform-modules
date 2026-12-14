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

variable "function" {
  description = "Workload function tag."
  type        = string
  default     = "networking"
}

variable "index" {
  description = "Resource index."
  type        = string
  default     = "01"
}

variable "resource_group_id" {
  description = "Parent Resource Group ID."
  type        = string
}

variable "address_space" {
  description = "VNet CIDR blocks."
  type        = list(string)
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}
