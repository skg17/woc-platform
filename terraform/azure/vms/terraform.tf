resource "azurerm_virtual_machine_extension" "tailscale" {
  name               = "install-tailscale"
  virtual_machine_id = azurerm_linux_virtual_machine.main.id

  publisher            = "Microsoft.Azure.Extensions"
  type                 = "CustomScript"
  type_handler_version = "2.1"

  auto_upgrade_minor_version = true

  protected_settings = jsonencode({
    script = base64encode(
      templatefile("${path.module}/scripts/bootstrap-tailscale.sh.tftpl", {
        key_vault_name = azurerm_key_vault.main.name
      })
    )
  })

  depends_on = [
    azurerm_role_assignment.vm_key_vault_secrets
  ]
}