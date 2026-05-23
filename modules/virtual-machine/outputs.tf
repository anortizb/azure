output "vm_name" {
  description = "Name of the virtual machine."
  value       = azurerm_linux_virtual_machine.main.name
}

output "vm_id" {
  description = "Resource ID of the virtual machine."
  value       = azurerm_linux_virtual_machine.main.id
}

output "public_ip_address" {
  description = "Allocated public IP address."
  value       = azurerm_public_ip.main.ip_address
}

output "public_ip_id" {
  description = "Resource ID of the Public IP."
  value       = azurerm_public_ip.main.id
}

output "private_ip_address" {
  description = "Private IP address of the NIC."
  value       = azurerm_network_interface.main.private_ip_address
}

output "nic_id" {
  description = "Resource ID of the Network Interface Card."
  value       = azurerm_network_interface.main.id
}
