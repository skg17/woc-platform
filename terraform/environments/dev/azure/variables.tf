variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "resource_group_name" {
  default = "woc-training"
  type    = string
}

variable "location" {
  default = "uksouth"
  type    = string
}

variable "vm_name" {
  default = "vm-woc-training"
  type    = string
}

variable "vm_size" {
  default = "Standard_B2ms"
  type    = string
}

variable "admin_username" {
  default = "wocadmin"
  type    = string
}

variable "ssh_public_key_path" {
  description = "SSH public key for the VM"
  default     = "~/.ssh/id_ed25519.pub"
  type        = string
}