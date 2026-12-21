resource "azurerm_role_assignment" "aca_acr_pull" {
  principal_id         = azurerm_user_assigned_identity.aca_acr_pull.principal_id
  role_definition_name = "AcrPull"
  scope                = azurerm_container_registry.main.id
}