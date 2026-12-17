# secondary nvme zfs pool
resource "proxmox_node_disk_zfs" "nvme" {
  node_name = "pve"
  name      = "nvme"
  devices   = ["/dev/disk/by-id/nvme-YOUR_SECOND_NVME_ID"]
  raidlevel = "single"

  ashift      = 12
  compression = "lz4"

  add_storage    = true
  cleanup_config = true
  cleanup_disks  = false
}

# nfs restic nvme mount
resource "proxmox_storage_nfs" "example" {
  id     = "example-nfs"
  nodes  = ["pve"]
  server = "10.0.0.10"
  export = "/exports/proxmox"

  content = ["snippets"]

  options                  = "vers=4.2"
  preallocation            = "metadata"
  snapshot_as_volume_chain = true

}

# nfs restic tank mount
resource "proxmox_storage_nfs" "example" {
  id     = "example-nfs"
  nodes  = ["pve"]
  server = "10.0.0.10"
  export = "/exports/proxmox"

  content = ["snippets"]

  options                  = "vers=4.2"
  preallocation            = "metadata"
  snapshot_as_volume_chain = true

}

# smb/cifs paperless mount - migrate paperless to truenas?
resource "proxmox_storage_cifs" "example" {
  id       = "restic-cifs"
  nodes    = ["pve"]
  server   = "10.0.0.20"
  share    = "proxmox"
  username = username
  password = password
  #   username = var.cifs_username
  #   password = var.cifs_password

  content = ["snippets"]

  # subdirectory = "restic"

  # options = "vers=3.1.1"
}

# proxmox backup server config
resource "proxmox_storage_pbs" "example" {
  id        = "example-pbs"
  nodes     = ["pve"]
  server    = "pbs.example.local"
  datastore = "backup"

  username    = "pbs-user"
  password    = "pbs-password"
  fingerprint = "AA:BB:CC:DD:EE:FF"

  content = ["backup"]

  encryption_key = "encryption-key"
}

# all four backup jobs
resource "proxmox_backup_job" "daily_backup" {
  id       = "daily-backup"
  schedule = "*-*-* 02:00"
  storage  = "local"
  all      = true
  mode     = "snapshot"
  compress = "zstd"
}

resource "proxmox_backup_job" "daily_backup" {
  id       = "daily-backup"
  schedule = "*-*-* 02:00"
  storage  = "local"
  all      = true
  mode     = "snapshot"
  compress = "zstd"
}

resource "proxmox_backup_job" "daily_backup" {
  id       = "daily-backup"
  schedule = "*-*-* 02:00"
  storage  = "local"
  all      = true
  mode     = "snapshot"
  compress = "zstd"
}

resource "proxmox_backup_job" "daily_backup" {
  id       = "daily-backup"
  schedule = "*-*-* 02:00"
  storage  = "local"
  all      = true
  mode     = "snapshot"
  compress = "zstd"
}
