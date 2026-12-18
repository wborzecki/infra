resource "proxmox_virtual_environment_container" "igpu" {
  node_name = var.igpu_lxc.node
  vm_id     = 500

  start_on_boot = true
  started       = false
  unprivileged  = true
  template      = false

  operating_system {
    template_file_id = "local:vztmpl/rockylinux-10-default_20251001_amd64.tar.xz" # TODO: replace with auto new one
    type             = "centos"
  }

  cpu {
    architecture = "amd64"
    cores        = 8
    units        = 100
  }

  memory {
    dedicated = 16384
    swap      = 8192
  }

  initialization {
    hostname = "igpu"

    user_account {
      password = var.defs.lxcpassword
      # split multi-line authorized_keys
      keys = [for k in split("\n", var.defs.sshkeys) : trimspace(k) if trimspace(k) != ""]
    }

    dns {
      servers = var.igpu_lxc.nameserver
    }

    ip_config {
      ipv4 {
        address = var.igpu_lxc.ip
        gateway = var.igpu_lxc.gw
      }
    }
  }

  network_interface {
    name     = "eth0"
    bridge   = "vmbr0"
    vlan_id  = var.igpu_lxc.tag
    firewall = true
  }

  disk {
    datastore_id = "local-zfs"
    size         = 120
  }

  # │ #1: error creating container: received an HTTP 403 response - Reason: Permission check failed (changing
  # │ feature flags (except nesting) is only allowed for root@pam
  # features {
  #   nesting = true
  #   mknod   = true
  #   fuse    = true
  #   keyctl  = true
  # }

  # │ #1: error creating container: received an HTTP 403 response - Reason: Permission check failed (mount
  # │ point type bind is only allowed for root@pam)
  # mount_point {
  #   volume    = "/mnt/containers/igpu"
  #   path      = "/mnt/mp"
  #   replicate = false
  # }

  # mount_point {
  #   volume    = "/srv/vol_restore/igpu"
  #   path      = "/mnt/vol_restore"
  #   replicate = false
  # }

  # mount_point {
  #   volume    = "/srv/vol_sync/igpu"
  #   path      = "/mnt/vol_sync"
  #   replicate = false
  # }

  #   # leaving it here for now
  #   mount_point {
  #     volume    = "/mnt/nas/paperless"
  #     path      = "/home/containers/mnt/paperless"
  #     replicate = false
  #   }

  # Device passthrough (dev0 .. dev3)
  # │ #1: error creating container: received an HTTP 403 response - Reason: Permission check failed
  # │ (configuring device passthrough is only allowed for root@pam)
  # device_passthrough {
  #   path = "/dev/dri/renderD128"
  #   uid  = 10000
  #   gid  = 993
  # }

  # device_passthrough {
  #   path = "/dev/dri/card0"
  #   uid  = 10000
  #   gid  = 44
  # }

  # device_passthrough {
  #   path = "/dev/kfd"
  #   uid  = 10000
  #   gid  = 993
  # }

  # device_passthrough {
  #   path = "/dev/accel/accel0"
  #   uid  = 10000
  #   gid  = 993
  # }

  lifecycle {
    ignore_changes = [
      operating_system[0].template_file_id,
    ]
  }

}

variable "igpu_lxc" {
  type = object({
    node       = string
    nameserver = list(string)
    gw         = string
    ip         = string
    tag        = number
  })
  sensitive = true
}
