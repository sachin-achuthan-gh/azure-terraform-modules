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
  default     = "compute"
}

variable "index" {
  description = "Resource index."
  type        = string
  default     = "01"
}

variable "resource_group_name" {
  description = "Resource Group name."
  type        = string
}

variable "subnet_id" {
  description = "Target Subnet Resource ID."
  type        = string
}

variable "admin_ssh_public_key" {
  description = "OpenSSH public key."
  type        = string
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}
