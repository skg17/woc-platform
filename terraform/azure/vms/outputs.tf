output "vm_private_ip" {
  description = "The private IP address of the virtual machine"
  value       = azurerm_network_interface.main.private_ip_address
}

output "vm_name" {
  description = "The name of the virtual machine"
  value       = azurerm_linux_virtual_machine.main.name
}

output "admin_username" {
  description = "The admin username for the virtual machine"
  value       = azurerm_linux_virtual_machine.main.admin_username
}