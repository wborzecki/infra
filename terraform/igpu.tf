resource "proxmox_lxc_guest" "igpu" {
  provider = telmate

  guest_id    = 500
  name        = "igpu"
  target_node = var.igpu_node
  # power_state        = "running"
  power_state        = "stopped"
  start_at_node_boot = true
  unprivileged       = true
  ssh_public_keys    = var.sshkeys
  password           = var.lxcpassword

  # TODO: remember to download it somehow unattended b4
  # dnf install -y openssh-server # using pct would be smth like this pct exec 500 -- ip a
  # enable ssh server - sshd
  # pct set 500 -features nesting=1,mknod=1
  # pct start 
  # nano /etc/pve/lxc/500.conf
  # # GPU card
  # lxc.cgroup2.devices.allow: c 226:* rwm
  # lxc.mount.entry: /dev/dri /dev/dri none bind,optional,create=dir
  # # Example id mapping              
  # lxc.idmap = g 0 100000 100       # root GID mapping
  # lxc.idmap = g 100 44 1           # container 'video' group → host 'video'
  # lxc.idmap = g 101 100045 65435   # rest
  template {
    file    = "rockylinux-10-default_20251001_amd64.tar.xz"
    storage = "local"
  }

  cpu {
    cores = 8
  }
  memory = 16384
  swap   = 8192

  features {
    unprivileged {
      nesting = true
      # create_device_nodes = true # reproduce later with ansible
    }
  }

  root_mount {
    storage = "nvme"
    size    = "120G"
  }


  dns {
    nameserver   = var.igpu_nameserver
    searchdomain = ""
  }

  network {
    id           = "net0" # 0 -> "net0"
    name         = "eth0"
    bridge       = "vmbr0"
    ipv4_address = var.igpu_ip
    ipv4_gateway = var.igpu_gw
    vlan_native  = var.igpu_tag
    # tag    = var.igpu_tag
    # ip6    = "auto"
  }
}


variable "igpu_node" {
  description = "LXC node"
  type        = string
  sensitive   = true
}

variable "igpu_nameserver" {
  description = "LXCs nameserver"
  type        = list(string)
  sensitive   = true
}

variable "igpu_gw" {
  description = "LXC gw address"
  type        = string
  sensitive   = true
}

variable "igpu_ip" {
  description = "LXC static ip"
  type        = string
  sensitive   = true
}

variable "igpu_tag" {
  description = "Network tag"
  type        = number
}
