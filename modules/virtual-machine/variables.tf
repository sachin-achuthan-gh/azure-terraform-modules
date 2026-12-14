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
  description = "Azure region where the Virtual Machine and associated resources will be deployed."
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
  description = "Workload function/tier tag applied to the Virtual Machine (e.g., compute, app)."
  type        = string
  default     = "compute"
  nullable    = false
}

variable "index" {
  description = "Resource index used in standardized naming (e.g., 01)."
  type        = string
  default     = "01"
  nullable    = false
}

variable "name" {
  description = "Optional explicit VM name override. Defaults to 'azu-vm-<appname>-<loc>-<env>-<index>'."
  type        = string
  default     = null

  validation {
    condition     = var.name == null || can(regex("^[a-zA-Z0-9][a-zA-Z0-9-]{0,62}[a-zA-Z0-9]$", var.name))
    error_message = "Virtual Machine name must be 2-64 characters, contain only letters, numbers, and hyphens, and start/end with an alphanumeric character."
  }
}

variable "resource_group_name" {
  description = "Name of the Resource Group containing the Virtual Machine."
  type        = string
  nullable    = false
}

variable "subnet_id" {
  description = "Resource ID of the Subnet where the Virtual Machine NIC will be attached."
  type        = string
  nullable    = false
}

variable "size" {
  description = "Azure VM SKU size (e.g., Standard_D2s_v5)."
  type        = string
  default     = "Standard_D2s_v5"
  nullable    = false
}

variable "admin_username" {
  description = "Administrator SSH username for the Linux Virtual Machine."
  type        = string
  default     = "azureuser"
  nullable    = false
}

variable "admin_ssh_public_key" {
  description = "OpenSSH public key used to authenticate the admin user."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^(ssh-rsa|ssh-ed25519|ecdsa-sha2-nistp256) ", trimspace(var.admin_ssh_public_key)))
    error_message = "admin_ssh_public_key must be a valid OpenSSH public key (ssh-rsa, ssh-ed25519, or ecdsa-sha2-nistp256)."
  }
}

variable "zone" {
  description = "Optional Availability Zone ('1', '2', or '3') for the VM, managed disks, and optional public IP."
  type        = string
  default     = null

  validation {
    condition     = var.zone == null || contains(["1", "2", "3"], var.zone)
    error_message = "zone must be null, '1', '2', or '3'."
  }
}

variable "network_interface_name" {
  description = "Optional custom name for the primary network interface. Defaults to 'azu-nic-<appname>-<loc>-<env>-<index>'."
  type        = string
  default     = null
}

variable "private_ip_address" {
  description = "Optional static private IP address for the VM NIC. Uses Dynamic allocation when null."
  type        = string
  default     = null
}

variable "create_public_ip" {
  description = "Whether to provision and attach a Standard Static Public IP. Disabled by default for private-first security."
  type        = bool
  default     = false
  nullable    = false
}

variable "public_ip_name" {
  description = "Optional custom name for the Public IP when create_public_ip is true. Defaults to 'azu-pip-<appname>-<loc>-<env>-<index>'."
  type        = string
  default     = null
}

variable "accelerated_networking_enabled" {
  description = "Enable Azure Accelerated Networking on the VM network interface."
  type        = bool
  default     = false
  nullable    = false
}

variable "ip_forwarding_enabled" {
  description = "Enable IP forwarding on the VM network interface."
  type        = bool
  default     = false
  nullable    = false
}

variable "encryption_at_host_enabled" {
  description = "Enable end-to-end encryption at host for VM temp disks and caches."
  type        = bool
  default     = true
  nullable    = false
}

variable "secure_boot_enabled" {
  description = "Enable UEFI Secure Boot (requires Trusted Launch / Gen2 compatible image and SKU)."
  type        = bool
  default     = true
  nullable    = false
}

variable "vtpm_enabled" {
  description = "Enable virtual Trusted Platform Module (vTPM) for Trusted Launch attestation."
  type        = bool
  default     = true
  nullable    = false
}

variable "patch_mode" {
  description = "OS patching mode ('ImageDefault' or 'AutomaticByPlatform')."
  type        = string
  default     = "AutomaticByPlatform"
  nullable    = false

  validation {
    condition     = contains(["ImageDefault", "AutomaticByPlatform"], var.patch_mode)
    error_message = "patch_mode must be 'ImageDefault' or 'AutomaticByPlatform'."
  }
}

variable "patch_assessment_mode" {
  description = "OS patch assessment mode ('ImageDefault' or 'AutomaticByPlatform')."
  type        = string
  default     = "AutomaticByPlatform"
  nullable    = false

  validation {
    condition     = contains(["ImageDefault", "AutomaticByPlatform"], var.patch_assessment_mode)
    error_message = "patch_assessment_mode must be 'ImageDefault' or 'AutomaticByPlatform'."
  }
}

variable "custom_data" {
  description = "Optional Base64-encoded cloud-init or custom script passed to the VM at boot."
  type        = string
  default     = null
}

variable "os_disk" {
  description = "Configuration for the OS managed disk."
  type = object({
    name                   = optional(string)
    caching                = optional(string, "ReadWrite")
    storage_account_type   = optional(string, "StandardSSD_LRS")
    disk_size_gb           = optional(number, 64)
    disk_encryption_set_id = optional(string)
  })
  default  = {}
  nullable = false
}

variable "source_image_id" {
  description = "Optional custom Shared Image Gallery or Managed Image ID. Overrides source_image_reference when set."
  type        = string
  default     = null
}

variable "source_image_reference" {
  description = "Marketplace image reference used when source_image_id is null."
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
  nullable = false
}

variable "data_disks" {
  description = "Map of additional managed data disks to create and attach to the VM."
  type = map(object({
    name                   = optional(string)
    lun                    = number
    disk_size_gb           = number
    storage_account_type   = optional(string, "StandardSSD_LRS")
    caching                = optional(string, "ReadOnly")
    disk_encryption_set_id = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "enable_system_assigned_identity" {
  description = "Enable a System-Assigned Managed Identity on the Virtual Machine."
  type        = bool
  default     = true
  nullable    = false
}

variable "user_assigned_identity_ids" {
  description = "List of User Assigned Managed Identity resource IDs to attach to the Virtual Machine."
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
