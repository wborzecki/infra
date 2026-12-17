variable "node_name" {
  type    = string
  default = "pve"
}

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
