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

variable "subnet_id" {
  description = "Target Subnet ID."
  type        = string
}

variable "private_connection_resource_id" {
  description = "Target PaaS Resource ID."
  type        = string
}

variable "subresource_names" {
  description = "Target subresource names."
  type        = list(string)
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}
