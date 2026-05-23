variable "resource_group_name" {
  description = "Name of the parent Resource Group."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "project" {
  description = "Project identifier."
  type        = string
}

variable "environment" {
  description = "Environment label."
  type        = string
}

variable "subnet_id" {
  description = "Resource ID of the subnet to attach the NIC."
  type        = string
}

variable "vm_name" {
  description = "Name for the virtual machine and derived resources."
  type        = string
}

variable "vm_size" {
  description = "Azure VM SKU."
  type        = string
}

variable "admin_username" {
  description = "Local administrator username."
  type        = string
}

variable "admin_password" {
  description = "Local administrator password."
  type        = string
  sensitive   = true
}

variable "zone" {
  description = "Availability Zone for the VM and Public IP."
  type        = string
}

variable "image_publisher" {
  description = "Publisher of the marketplace image."
  type        = string
}

variable "image_offer" {
  description = "Offer of the marketplace image."
  type        = string
}

variable "image_sku" {
  description = "SKU of the marketplace image."
  type        = string
}

variable "image_version" {
  description = "Version of the marketplace image."
  type        = string
  default     = "latest"
}

variable "os_disk_size_gb" {
  description = "OS disk size in GB."
  type        = number
}

variable "os_disk_type" {
  description = "Storage account type for the OS disk."
  type        = string
}

variable "tags" {
  description = "Map of tags to apply to all VM resources."
  type        = map(string)
  default     = {}
}
