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

variable "vnet_address_space" {
  description = "CIDR address space for the Virtual Network."
  type        = list(string)
}

variable "subnet_address_prefix" {
  description = "CIDR prefix for the primary subnet."
  type        = string
}

variable "tags" {
  description = "Map of tags to apply to all networking resources."
  type        = map(string)
  default     = {}
}
