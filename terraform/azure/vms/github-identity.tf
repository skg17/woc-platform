data "github_user" "owner" {
  username = var.github_user
}

data "github_repository" "repo" {
  full_name = "${var.github_user}/${var.github_repo}"
}

locals {
  oidc_subject = "repo:${data.github_user.owner.username}@${data.github_user.owner.id}/${data.github_repository.repo.name}@${data.github_repository.repo.repo_id}:ref:refs/heads/main"
}

resource "azuread_application" "github_actions_woc" {
  display_name = "${var.project}-github-actions"
}

resource "azuread_service_principal" "github_actions_woc" {
  client_id = azuread_application.github_actions_woc.client_id
}

resource "azuread_application_federated_identity_credential" "github_actions_woc" {
  application_id = azuread_application.github_actions_woc.id

  display_name = "github-actions"
  description  = "Federated identity credential for GitHub Actions to seed AZ KV"

  issuer    = "https://token.actions.githubusercontent.com"
  subject   = local.oidc_subject
  audiences = ["api://AzureADTokenExchange"]
}

resource "azurerm_role_assignment" "github_actions_woc_kv_secrets" {
  scope                = azurerm_key_vault.main.id
  role_definition_name = "Key Vault Secrets Officer"

  principal_id   = azuread_service_principal.github_actions_woc.object_id
  principal_type = "ServicePrincipal"
}