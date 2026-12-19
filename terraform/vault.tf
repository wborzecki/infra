data "vault_kv_secret_v2" "proxmox" {
  mount = "infra"
  name  = "proxmox/pm"
}

data "vault_kv_secret_v2" "defs" {
  mount = "infra"
  name  = "proxmox/defaults"
}

data "vault_kv_secret_v2" "proxmox_randy" {
  mount = "infra"
  name  = "proxmox/proxmox_randy"
}

data "vault_kv_secret_v2" "proxmox_nfs_shares" {
  mount = "infra"
  name  = "proxmox/proxmox_nfs_shares"
}

data "vault_kv_secret_v2" "pbs" {
  mount = "infra"
  name  = "proxmox/pbs"
}

locals {
  pm                 = jsondecode(data.vault_kv_secret_v2.proxmox.data_json)
  proxmox_randy      = jsondecode(data.vault_kv_secret_v2.proxmox_randy.data_json)
  defs               = jsondecode(data.vault_kv_secret_v2.defs.data_json)
  proxmox_nfs_shares = jsondecode(data.vault_kv_secret_v2.proxmox_nfs_shares.data_json)
  pbs                = jsondecode(data.vault_kv_secret_v2.pbs.data_json)
}
