resource "azurerm_user_assigned_identity" "aca_acr_pull" {
  name                = "${var.project}-aca-acr-pull"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location

  tags = local.common_tags
}