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
  default     = "platform"
}

variable "index" {
  description = "Resource index."
  type        = string
  default     = "01"
}

variable "lock_level" {
  description = "Optional management lock level."
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}
