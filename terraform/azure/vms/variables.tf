variable "subscription_id" {
  description = "The subscription ID for the Azure resources"
  type        = string
}

variable "tenant_id" {
  description = "The tenant ID for the Azure resources"
  type        = string
}

variable "location" {
  description = "The location of the resources"
  type        = string
  default     = "ukwest"
}

variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
  default     = "woc-vm-rg"
}

variable "project" {
  description = "The project for the VMs"
  type        = string
  default     = "woc"
}

variable "vnet_address_space" {
  description = "The address space for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_address_prefixes" {
  description = "The address prefixes for the subnet"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "vm_size" {
  description = "The size of the virtual machine"
  type        = string
  default     = "Standard_D2as_v7"
}

variable "vm_ssh_public_key_path" {
  description = "The path to the SSH public key for the virtual machine"
  type        = string
  default     = "~/.ssh/woc-platform-azure.pub"
}

variable "key_vault_name" {
  description = "The name of the Azure Key Vault"
  type        = string
}

variable "github_repo" {
  description = "The GitHub repository for the application"
  type        = string
  default     = "woc-platform"
}

variable "github_user" {
  description = "The GitHub repository for the application"
  type        = string
  default     = "skg17"
}