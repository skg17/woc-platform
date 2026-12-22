resource "azuread_application" "github_actions_woc" {
  display_name = "${var.project}-github-actions"
}

resource "azuread_service_principal" "github_actions_woc" {
  client_id = azuread_application.github_actions_woc.client_id
}

resource "azuread_application_federated_identity_credential" "github_actions_woc" {
  application_id = azuread_application.github_actions_woc.id

  display_name = "${var.project}-github-actions"
  description  = "Federated identity credential for GitHub Actions to seed AZ KV"

  issuer    = "https://token.actions.githubusercontent.com"
  subject   = "repo:${var.github_repo}:ref:refs/heads/main"
  audiences = ["api://AzureADTokenExchange"]
}

resource "azurerm_role_assignment" "github_actions_woc_kv_secrets" {
  scope                = azurerm_key_vault.main.id
  role_definition_name = "Key Vault Secrets Officer"

  principal_id   = azuread_service_principal.github_actions_woc.object_id
  principal_type = "ServicePrincipal"
}