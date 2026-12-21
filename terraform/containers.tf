variable "containers_core" {
  description = "LXC containers vars (tracked in Git)"
  type = map(object({
    vm_id            = number
    node             = string
    template_file_id = optional(string, "local:vztmpl/rockylinux-10-default_20251001_amd64.tar.xz")
    cores            = optional(number, 2)
    memory           = optional(number, 2048)
    disk_size        = optional(number, 10)
    volume_sync      = optional(string)
    volume_restore   = optional(string)
    datastore_id     = optional(string, "local-zfs")
  }))
}

data "vault_kv_secret_v2" "containers_network" {
  mount = "infra"
  name  = "proxmox/containers_network"
}

locals {
  containers_network_decoded = {
    for k, raw_json in data.vault_kv_secret_v2.containers_network.data : k => jsondecode(raw_json)
  }

  containers_network = {
    for k, net in local.containers_network_decoded : k => {
      bridge     = net.bridge
      ip         = net.ip
      gateway    = net.gateway
      ip6        = try(net.ip6, null)
      gateway6   = try(net.gateway6, null)
      nameserver = net.nameserver
      vlan_id    = tonumber(net.vlan_id)
      mac        = try(net.mac, null)
    }
  }

  containers = {
    for k, core in var.containers_core : k => merge(core, local.containers_network[k])
  }
}

resource "proxmox_virtual_environment_container" "container" {
  depends_on = [
    proxmox_hardware_mapping_dir.shares,
  ]

  for_each = local.containers


  vm_id     = each.value.vm_id
  node_name = each.value.node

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
    cores        = each.value.cores
    units        = 100
  }

  memory {
    dedicated = each.value.memory
    swap      = 8192
  }

  initialization {
    hostname = each.key

    user_account {
      password = local.defs.lxcpassword
      # split multi-line authorized_keys
      keys = [for k in split("\n", local.defs.sshkeys) : trimspace(k) if trimspace(k) != ""]
      # keys = [local.defs.sshkeys]
    }

    dns {
      servers = each.value.nameserver
      # servers = [each.value.nameserver]
    }

    ip_config {
      ipv4 {
        address = each.value.ip
        gateway = each.value.gateway
      }
      # ipv6 {
      #   address = each.value.ip6
      #   gateway = each.value.gateway6
      # }
    }
  }

  network_interface {
    name     = "eth0"
    bridge   = each.value.bridge
    vlan_id  = each.value.vlan_id
    firewall = true
    # mac_address = each.value.mac
  }

  disk {
    datastore_id = each.value.datastore_id
    size         = each.value.disk_size
  }

  # # feature flags (except nesting) is only allowed for root@pam
  # features {
  #   nesting = true
  #   mknod   = true
  #   fuse    = true
  #   keyctl  = true
  # }

  # # (point type bind is only allowed for root@pam)
  # mount_point {
  #   volume    = "/mnt/containers/igpu"
  #   path      = "/mnt/mp"
  #   replicate = false
  # }

  # mount_point {
  #   volume    = each.value.volume_restore
  #   path      = "/mnt/vol_restore"
  #   replicate = false
  # }

  # mount_point {
  #   volume    = each.value.volume_sync
  #   path      = "/mnt/vol_sync"
  #   replicate = false
  # }

  #   # leaving it here for now
  #   mount_point {
  #     volume    = "/mnt/nas/paperless"
  #     path      = "/home/containers/mnt/paperless"
  #     replicate = false
  #   }

  # # (configuring device passthrough is only allowed for root@pam)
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
