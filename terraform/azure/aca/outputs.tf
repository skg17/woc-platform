output "resource_group_name" {
  description = "The name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "acr_login_server" {
  description = "The login server of the Azure Container Registry"
  value       = "${var.acr_name}.azurecr.io"
}

output "container_app_environment_id" {
  description = "The ID of the Azure Container App Environment"
  value       = azurerm_container_app_environment.main.id
}

output "container_app_url" {
  description = "The URL of the Azure Container App"
  value       = "https://${azurerm_container_app.main.latest_revision_fqdn}"
}

output "github_client_id" {
  description = "The client ID of the GitHub Actions Azure AD application registration"
  value       = azuread_application_registration.github_actions.client_id
}

output "tenant_id" {
  description = "The tenant ID for the Azure resources"
  value       = var.tenant_id
}