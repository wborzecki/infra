variable "vault" {
  type = object({
    addr      = string
    role_id   = string
    secret_id = string
  })
  sensitive = true
}

# variable "pm" {
#   type = object({
#     api_url          = string
#     api_token_id     = string
#     api_token_secret = string
#   })
#   sensitive = true
# }

# # proxmox.tf / storage.tf vars
# variable "node_name" {
#   type    = string
#   default = "pve"
# }

# variable "nvme_disk_id" {
#   type      = string
#   sensitive = true
# }

# variable "proxmox_randy" {
#   description = "Proxmox randy host settings"
#   type = object({
#     ip                = string
#     gateway           = string
#     secondary_nvme_id = string
#   })
#   sensitive = true
# }

# variable "proxmox_nfs_shares" {
#   description = "NFS storage server and export paths"
#   type = object({
#     server          = string
#     restic_nvme_exp = string
#     restic_tank_exp = string
#   })
#   sensitive = true
# }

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

# variable "pbs" {
#   description = "Proxmox Backup Server connection and encryption settings"
#   type = object({
#     ip             = string
#     username       = string
#     password       = string
#     fingerprint    = string
#     encryption_key = string
#   })
#   sensitive = true
# }

# # defaults
# variable "defs" {
#   type = object({
#     target_node = string
#     ipconfig0   = string
#     ciuser      = string
#     cipassword  = string
#     lxcpassword = string
#     sshkeys     = string
#   })
#   sensitive = true
# }
