# ---------------------------------------------------------------------------
# Global
# ---------------------------------------------------------------------------
variable "resource_group_name" {
  description = "Name of the Azure Resource Group."
  type        = string
}

variable "location" {
  description = "Azure region where all resources will be deployed."
  type        = string
}

variable "project" {
  description = "Project identifier used in resource naming and tagging."
  type        = string
}

variable "environment" {
  description = "Environment label (e.g. lab, dev, prod)."
  type        = string
  default     = "lab"
}

# ---------------------------------------------------------------------------
# Networking
# ---------------------------------------------------------------------------
variable "vnet_address_space" {
  description = "CIDR address space for the Virtual Network."
  type        = list(string)
}

variable "subnet_address_prefix" {
  description = "CIDR prefix for the primary subnet."
  type        = string
}

# ---------------------------------------------------------------------------
# Virtual Machine
# ---------------------------------------------------------------------------
variable "vm_name" {
  description = "Base name for the virtual machine resource."
  type        = string
}

variable "vm_size" {
  description = "Azure VM SKU (e.g. Standard_D2s_v3)."
  type        = string
}

variable "admin_username" {
  description = "Local administrator username for the VM."
  type        = string
}

variable "admin_password" {
  description = "Local administrator password for the VM. Injected via GitHub Actions secret."
  type        = string
  sensitive   = true
}

variable "zone" {
  description = "Availability Zone where the VM and Public IP will be pinned."
  type        = string

  validation {
    condition     = contains(["1", "2", "3"], var.zone)
    error_message = "zone must be '1', '2', or '3'."
  }
}

# ---------------------------------------------------------------------------
# OS Image
# ---------------------------------------------------------------------------
variable "image_publisher" {
  description = "Publisher of the VM marketplace image."
  type        = string
}

variable "image_offer" {
  description = "Offer name of the VM marketplace image."
  type        = string
}

variable "image_sku" {
  description = "SKU of the VM marketplace image."
  type        = string
}

variable "image_version" {
  description = "Version of the VM marketplace image."
  type        = string
  default     = "latest"
}

# ---------------------------------------------------------------------------
# OS Disk
# ---------------------------------------------------------------------------
variable "os_disk_size_gb" {
  description = "OS managed disk size in GB."
  type        = number
  default     = 30
}

variable "os_disk_type" {
  description = "Storage account type for the OS managed disk."
  type        = string
  default     = "Standard_LRS"

  validation {
    condition     = contains(["Standard_LRS", "StandardSSD_LRS", "Premium_LRS"], var.os_disk_type)
    error_message = "os_disk_type must be Standard_LRS, StandardSSD_LRS, or Premium_LRS."
  }
}
