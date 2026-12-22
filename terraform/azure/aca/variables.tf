variable "subscription_id" {
  description = "The subscription ID for the Azure resources"
  type        = string
}

variable "tenant_id" {
  description = "The tenant ID for the Azure resources"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
  default     = "finale-rg"
}

variable "acr_name" {
  description = "The name of the container registry"
  type        = string
  default     = "finale"
}

variable "acr_sku" {
  description = "The SKU of the container registry"
  type        = string
  default     = "Basic"
}

variable "location" {
  description = "The location of the resources"
  type        = string
  default     = "uksouth"
}

variable "app_name" {
  description = "The name of the Azure AD application registration"
  type        = string
  default     = "github-actions-acr-push"
}

variable "container_app_name" {
  description = "The name of the Azure Container App"
  type        = string
  default     = "fin-ale"
}

variable "github_repo" {
  description = "The GitHub repository for the application"
  type        = string
  default     = "skg17/fin-ale"
}

variable "project" {
  description = "The project for the container registry"
  type        = string
  default     = "fin-ale"
}

variable "cloudflare_zone" {
  description = "Domain used to expose the ACA instance to the Internet"
  type        = string
}

variable "cloudflare_zone_id" {
  description = "Zone ID for your domain"
  type        = string
}

variable "cloudflare_account_id" {
  description = "Account ID for your Cloudflare account"
  type        = string
  sensitive   = true
}

variable "cloudflare_cname" {
  description = "CNAME for your Cloudflare tunnel"
  type        = string
  default     = "finale"
}

variable "cloudflare_token" {
  description = "Cloudflare API token"
  type        = string
  sensitive   = true
}