output "resource_group_name" {
  description = "Name of the deployed Resource Group."
  value       = azurerm_resource_group.main.name
}

output "public_ip_address" {
  description = "Public IP address of the virtual machine."
  value       = module.virtual_machine.public_ip_address
}

output "vm_name" {
  description = "Name of the deployed virtual machine."
  value       = module.virtual_machine.vm_name
}

output "nginx_url" {
  description = "HTTP URL to verify Nginx is accessible."
  value       = "http://${module.virtual_machine.public_ip_address}"
}

output "ssh_command" {
  description = "SSH command to connect to the VM."
  value       = "ssh ${var.admin_username}@${module.virtual_machine.public_ip_address}"
  sensitive   = false
}

output "vnet_name" {
  description = "Name of the deployed Virtual Network."
  value       = module.networking.vnet_name
}

output "subnet_id" {
  description = "Resource ID of the primary subnet."
  value       = module.networking.subnet_id
}
