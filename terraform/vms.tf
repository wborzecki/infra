# variable "vms" {
#   description = "VMs to create, keyed by name"
#   type = map(object({
#     vm_id        = number
#     node         = string
#     bridge       = string
#     ip           = string # CIDR, e.g. "10.0.10.21/24"
#     gateway      = string
#     nameserver   = string
#     vlan_id      = number
#     mac          = optional(string) # omit to let Proxmox generate one
#     datastore_id = optional(string, "nvme")
#     mapping      = optional(string)
#     cores        = optional(number, 2)
#     memory       = optional(number, 2048)
#     disk_size    = optional(number, 10)
#     template_id  = optional(number, 9011)
#   }))
#   sensitive = true
# }

variable "vms_core" {
  description = "Hardware and non-sensitive VM specifications (tracked in Git)"
  type = map(object({
    vm_id           = number
    node            = string
    datastore_id    = optional(string, "nvme")
    mapping_sync    = optional(string)
    mapping_restore = optional(string)
    cores           = optional(number, 2)
    memory          = optional(number, 2048)
    disk_size       = optional(number, 10)
    template_id     = optional(number, 9011)
  }))
}

variable "vms_network" {
  description = "Network details and secrets (ignored by Git)"
  type = map(object({
    bridge     = string
    ip         = string
    gateway    = string
    ip6        = optional(string)
    gateway6   = optional(string)
    nameserver = string
    vlan_id    = number
    mac        = optional(string)
  }))
  sensitive = true
}

locals {
  vms = {
    for k, core in var.vms_core : k => merge(core, var.vms_network[k])
  }
}

resource "proxmox_virtual_environment_vm" "vm" {
  provider = bpg
  # depends_on = [proxmox_hardware_mapping_dir.shares]
  # for_each = var.vms # for_each
  for_each = local.vms # for_each

  vm_id     = each.value.vm_id
  name      = each.key
  node_name = each.value.node
  on_boot   = true
  started   = true
  machine   = "q35"

  agent {
    enabled = true
  }

  cpu {
    cores   = each.value.cores
    sockets = 1
    type    = "host"
    numa    = true
  }

  memory {
    dedicated = each.value.memory
  }

  initialization {
    datastore_id = each.value.datastore_id
    interface    = "ide2"

    user_account {
      username = var.ciuser
      password = var.cipassword
      keys     = [var.sshkeys]
    }

    ip_config {
      ipv4 {
        address = each.value.ip
        gateway = each.value.gateway
      }
      ipv6 {
        address = each.value.ip6
        gateway = each.value.gateway6
      }
    }

    dns {
      servers = [each.value.nameserver]
    }
  }

  clone {
    vm_id   = each.value.template_id
    full    = true
    retries = 3
  }

  disk {
    datastore_id = each.value.datastore_id
    interface    = "scsi0"
    size         = each.value.disk_size
    ssd          = true
    file_format  = "raw"
  }

  network_device {
    bridge      = each.value.bridge
    model       = "virtio"
    vlan_id     = each.value.vlan_id
    mac_address = each.value.mac
  }

  serial_device {}

  virtiofs {
    mapping = each.value.mapping_sync
  }

  virtiofs {
    mapping = each.value.mapping_restore
  }
}
