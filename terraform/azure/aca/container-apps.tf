resource "azurerm_container_app" "main" {
  name                         = var.container_app_name
  resource_group_name          = azurerm_resource_group.main.name
  container_app_environment_id = azurerm_container_app_environment.main.id

  revision_mode = "Single"

  identity {
    type = "UserAssigned"

    identity_ids = [
      azurerm_user_assigned_identity.aca_acr_pull.id
    ]
  }

  registry {
    server   = azurerm_container_registry.main.login_server
    identity = azurerm_user_assigned_identity.aca_acr_pull.id
  }

  template {
    min_replicas = 0
    max_replicas = 2

    container {
      name   = var.container_app_name
      image  = "${azurerm_container_registry.main.login_server}/${var.project}:latest"
      cpu    = 0.5
      memory = "1.0Gi"
    }
  }

  ingress {
    external_enabled           = false
    allow_insecure_connections = true
    target_port                = 8080
    transport                  = "auto"

    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }

  tags = local.common_tags
}

resource "azurerm_container_app" "cloudflared" {
  name                         = "cloudflared"
  resource_group_name          = azurerm_resource_group.main.name
  container_app_environment_id = azurerm_container_app_environment.main.id

  revision_mode = "Single"

  secret {
    name  = "cf-tunnel-token"
    value = data.cloudflare_zero_trust_tunnel_cloudflared_token.aca_tunnel_token.token
  }

  template {
    min_replicas = 1
    max_replicas = 2

    container {
      name   = "cloudflared"
      image  = "cloudflare/cloudflared:latest"
      cpu    = 0.25
      memory = "0.5Gi"
      args   = ["tunnel", "--no-autoupdate", "run"]

      env {
        name        = "TUNNEL_TOKEN"
        secret_name = "cf-tunnel-token"
      }
    }
  }

  tags = local.common_tags
}