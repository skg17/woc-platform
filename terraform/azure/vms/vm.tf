resource "azurerm_linux_virtual_machine" "main" {
  name                = "${var.project}-vm"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location

  size                            = var.vm_size
  admin_username                  = "${var.project}-admin"
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.main.id
  ]

  identity {
    type = "SystemAssigned"
  }

  admin_ssh_key {
    username   = "${var.project}-admin"
    public_key = file(pathexpand(var.vm_ssh_public_key_path))
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }

  tags = local.common_tags
}