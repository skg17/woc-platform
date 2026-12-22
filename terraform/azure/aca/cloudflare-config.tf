resource "cloudflare_zero_trust_tunnel_cloudflared" "aca_tunnel" {
  account_id = var.cloudflare_account_id
  name       = "Terraform ${azurerm_container_app.main.name} ACA tunnel"
  config_src = "cloudflare"
}

data "cloudflare_zero_trust_tunnel_cloudflared_token" "aca_tunnel_token" {
  account_id = var.cloudflare_account_id
  tunnel_id  = cloudflare_zero_trust_tunnel_cloudflared.aca_tunnel.id
}

resource "cloudflare_dns_record" "aca-tunnel-cname" {
  zone_id = var.cloudflare_zone_id
  name    = "${var.cloudflare_cname}.${var.cloudflare_zone}"
  content = "${cloudflare_zero_trust_tunnel_cloudflared.aca_tunnel.id}.cfargotunnel.com"
  type    = "CNAME"
  ttl     = 1
  proxied = true
}

resource "cloudflare_zero_trust_tunnel_cloudflared_config" "aca_tunnel_config" {
  tunnel_id  = cloudflare_zero_trust_tunnel_cloudflared.aca_tunnel.id
  account_id = var.cloudflare_account_id
  config = {
    ingress = [
      {
        hostname = cloudflare_dns_record.aca-tunnel-cname.name
        service  = "http://${azurerm_container_app.main.ingress[0].fqdn}"
        origin_request = {
          http_host_header = azurerm_container_app.main.ingress[0].fqdn
        }
      },
      {
        service = "http_status:404"
      }
    ]
  }
}