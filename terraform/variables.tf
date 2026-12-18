# proxmox.tf / storage.tf vars
variable "node_name" {
  type    = string
  default = "pve"
}

variable "proxmox_network" {
  description = "Proxmox host network settings"
  type = object({
    ip      = string
    gateway = string
  })
  sensitive = true
}

variable "nvme_disk_id" {
  type      = string
  sensitive = true
}

variable "nfs_shares" {
  description = "NFS storage server and export paths"
  type = object({
    server          = string
    restic_nvme_exp = string
    restic_tank_exp = string
  })
  sensitive = true
}

# # not needed atm
# variable "cifs_shares" {
#   description = "CIFS/SMB storage credentials"
#   type = object({
#     server   = string
#     username = string
#     password = string
#   })
#   sensitive = true
# }

variable "pbs" {
  description = "Proxmox Backup Server connection and encryption settings"
  type = object({
    ip             = string
    username       = string
    password       = string
    fingerprint    = string
    encryption_key = string
  })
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
