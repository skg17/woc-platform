output "vm_public_ip" {
  description = "VM public IP address"
  value       = azurerm_public_ip.main.ip_address
}

output "vm_private_ip" {
  description = "VM private IP address"
  value       = azurerm_network_interface.main.private_ip_address
}

output "vm_name" {
  value = azurerm_linux_virtual_machine.main.name
}