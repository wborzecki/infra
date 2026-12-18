# secondary nvme zfs pool
resource "proxmox_node_disk_zfs" "nvme" {
  node_name = var.node_name
  name      = "nvme"
  devices   = [var.nvme_disk_id]
  raidlevel = "single"

  ashift      = 12
  compression = "lz4"

  add_storage    = true
  cleanup_config = true
  cleanup_disks  = false
}

# nfs restic nvme mount
resource "proxmox_storage_nfs" "restic_nvme" {
  id     = "restic-nvme"
  nodes  = [var.node_name]
  server = var.nfs_shares.server
  export = var.nfs_shares.restic_nvme_exp

  content = ["snippets"]

  options = "vers=3"
}

# nfs restic tank mount
resource "proxmox_storage_nfs" "restic_tank" {
  id     = "restic-tank"
  nodes  = [var.node_name]
  server = var.nfs_shares.server
  export = var.nfs_shares.restic_tank_exp

  content = ["snippets"]

  options = "vers=3"
}

# # smb/cifs paperless mount example if ever needed
# resource "proxmox_storage_cifs" "paperless" {
#   id       = "paperless"
#   nodes    = [var.node_name]
#   server   = var.cifs_shares.server
#   share    = "paperless"
#   username = var.cifs_shares.username
#   password = var.cifs_shares.password

#   content = ["snippets"]

#   # subdirectory = "restic"

#   options = "vers=3.1.1"
# }

# proxmox backup server config
resource "proxmox_storage_pbs" "pbs" {
  id        = "pbs"
  nodes     = [var.node_name]
  server    = var.pbs.ip
  datastore = "pbs"

  username    = var.pbs.username
  password    = var.pbs.password
  fingerprint = var.pbs.fingerprint

  content = ["backup"]

  encryption_key = var.pbs.encryption_key
}

# all four backup jobs
resource "proxmox_backup_job" "local_vms" {
  id                = "local-vms"
  node              = var.node_name
  schedule          = "*-*-* 04:00:00"
  storage           = "local"
  vmid              = ["100", "200", "300", "400", "1100", "1300", "1400", "1500", "1600", "2400", "2500", "700", "1700", "600", "9999"]
  enabled           = true
  mode              = "snapshot"
  compress          = "zstd"
  notes_template    = "{{guestname}}"
  notification_mode = "notification-system"

  prune_backups = {
    "keep-last" = "3"
  }
}

resource "proxmox_backup_job" "pbs_vms" {
  id                = "pbs-vms"
  node              = var.node_name
  schedule          = "*-*-* 04:30:00"
  storage           = "pbs"
  vmid              = ["100", "200", "300", "400", "700", "1100", "1300", "1400", "1500", "1600", "2400", "2500", "1700", "600", "9999"]
  enabled           = true
  mode              = "snapshot"
  notes_template    = "{{guestname}}"
  notification_mode = "notification-system"

  prune_backups = {
    "keep-daily"  = "7"
    "keep-weekly" = "4"
  }
}

resource "proxmox_backup_job" "local_lxcs" {
  id                = "local-lxcs"
  node              = var.node_name
  schedule          = "*-*-* 04:15:00"
  storage           = "local"
  vmid              = ["500"]
  enabled           = false
  mode              = "suspend"
  compress          = "zstd"
  notes_template    = "{{guestname}}"
  notification_mode = "notification-system"

  prune_backups = {
    "keep-last" = "3"
  }
}

resource "proxmox_backup_job" "pbs_lxcs" {
  id                = "pbs-lxcs"
  node              = var.node_name
  schedule          = "*-*-* 04:45:00"
  storage           = "pbs"
  vmid              = ["500"]
  enabled           = false
  mode              = "suspend"
  notes_template    = "{{guestname}}"
  notification_mode = "notification-system"

  prune_backups = {
    "keep-daily"  = "7"
    "keep-weekly" = "4"
  }
}
