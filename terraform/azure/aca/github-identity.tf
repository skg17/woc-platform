resource "azuread_application_registration" "github_actions" {
  display_name     = var.app_name
  sign_in_audience = "AzureADMyOrg"
}

resource "azuread_service_principal" "github_actions" {
  client_id = azuread_application_registration.github_actions.client_id
}

resource "azuread_application_federated_identity_credential" "github_main" {
  application_id = azuread_application_registration.github_actions.id

  display_name = "github-actions"
  description  = "Federated identity credential for GitHub Actions to access Azure resources"

  issuer    = "https://token.actions.githubusercontent.com"
  subject   = "repo:${var.github_repo}:ref:refs/heads/main"
  audiences = ["api://AzureADTokenExchange"]
}

resource "azurerm_role_assignment" "github_actions_acr_push" {
  principal_id         = azuread_service_principal.github_actions.object_id
  role_definition_name = "AcrPush"
  scope                = azurerm_container_registry.main.id
}