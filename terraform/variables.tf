# proxmox.tf / storage.tf vars
variable "node_name" {
  type    = string
  default = "pve"
}

variable "proxmox_ip" {
  type      = string
  sensitive = true
}

variable "proxmox_gateway" {
  type      = string
  sensitive = true
}

variable "nvme_disk_id" {
  type      = string
  sensitive = true
}

variable "proxmox_nas_ip" {
  type      = string
  sensitive = true
}

variable "restic_nvme_export" {
  type      = string
  sensitive = true
}

variable "restic_tank_export" {
  type      = string
  sensitive = true
}

variable "cifs_username" {
  type      = string
  sensitive = true
}

variable "cifs_password" {
  type      = string
  sensitive = true
}

variable "pbs_ip" {
  type      = string
  sensitive = true
}

variable "pbs_username" {
  type      = string
  sensitive = true
}

variable "pbs_password" {
  type      = string
  sensitive = true
}

variable "pbs_fingerprint" {
  type      = string
}

variable "pbs_encryption_key" {
  type      = string
  sensitive = true
}

# others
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
