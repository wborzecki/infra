# repository/mirrors config
resource "proxmox_apt_standard_repository" "no_subscription" {
  node   = "randy"
  handle = "no-subscription"
}

resource "proxmox_apt_repository" "pve_enterprise" {
  node      = "randy"
  file_path = "/etc/apt/sources.list.d/pve-enterprise.sources"
  index     = 0
  enabled   = false
}

resource "proxmox_apt_repository" "ceph_enterprise" {
  node      = "randy"
  file_path = "/etc/apt/sources.list.d/ceph.sources"
  index     = 0
  enabled   = false
}

# network interfaces
resource "proxmox_network_linux_bridge" "vmbr0" {
  node_name = "randy"
  name      = "vmbr0"

  address = local.proxmox_randy.ip
  gateway = local.proxmox_randy.gateway

  ports      = ["nic0"]
  vlan_aware = true
  vids       = "2-4094"

  reload = true
}

resource "proxmox_network_linux_bridge" "vmbr1" {
  node_name = "randy"
  name      = "vmbr1"

  ports      = ["nic1"]
  vlan_aware = true
  vids       = "2-4094"

  reload = true
}
