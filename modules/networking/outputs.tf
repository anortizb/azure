output "vnet_name" {
  description = "Name of the Virtual Network."
  value       = azurerm_virtual_network.main.name
}

output "vnet_id" {
  description = "Resource ID of the Virtual Network."
  value       = azurerm_virtual_network.main.id
}

output "subnet_id" {
  description = "Resource ID of the primary subnet."
  value       = azurerm_subnet.main.id
}

output "subnet_name" {
  description = "Name of the primary subnet."
  value       = azurerm_subnet.main.name
}

output "nsg_id" {
  description = "Resource ID of the Network Security Group."
  value       = azurerm_network_security_group.main.id
}
