variable "pm_api_url" {
  description = "Proxmox API url"
  type        = string
  sensitive   = true
}

variable "pm_api_token_secret" {
  description = "Proxmox API token secret"
  type        = string
  sensitive   = true
}

variable "pm_api_token_id" {
  description = "Proxmox API token id"
  type        = string
  sensitive   = true
}

variable "target_node" {
  description = "Target node"
  type        = string
  sensitive   = true
}

variable "ipconfig0" {
  description = "Cloud Init ipconfig0"
  type        = string
  sensitive   = true
}

# variable "nameserver" {
#   description = "Cloud Init nameserver"
#   type        = string
#   sensitive   = true
# }

variable "ciuser" {
  description = "Cloud Init user"
  type        = string
  sensitive   = true
}

variable "cipassword" {
  description = "Cloud Init user password"
  type        = string
  sensitive   = true
}

variable "lxcpassword" {
  description = "Cloud Init user password"
  type        = string
  sensitive   = true
}

variable "sshkeys" {
  description = "SSH public keys"
  type        = string
  sensitive   = true
}

variable "termux_sshkey_pub" {
  description = "SSH termux pub key"
  type        = string
  sensitive   = true
}



