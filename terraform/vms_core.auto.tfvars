vms_core = {
  unifi = {
    vm_id           = 100
    node            = "randy"
    mapping_sync    = "vol-sync-unifi"
    mapping_restore = "vol-restore-unifi"
    cores           = 2
    memory          = 2048
    disk_size       = 20
    template_id     = 9011
  }
  traefik = {
    vm_id           = 200
    node            = "randy"
    mapping_sync    = "vol-sync-traefik"
    mapping_restore = "vol-restore-traefik"
    cores           = 1
    memory          = 2048
    disk_size       = 10
    template_id     = 9011
  }
  ha = {
    vm_id           = 300
    node            = "randy"
    mapping_sync    = "vol-sync-ha"
    mapping_restore = "vol-restore-ha"
    cores           = 2
    memory          = 4096
    disk_size       = 32
    template_id     = 9011
  }
  home = {
    vm_id           = 400
    node            = "randy"
    mapping_sync    = "vol-sync-home"
    mapping_restore = "vol-restore-home"
    cores           = 4
    memory          = 6144
    disk_size       = 40
    template_id     = 9011
  }
  otbr = {
    vm_id           = 600
    node            = "randy"
    mapping_sync    = "vol-sync-otbr"
    mapping_restore = "vol-restore-otbr"
    cores           = 1
    memory          = 1024
    disk_size       = 20
    template_id     = 9011
  }
  iptv = {
    vm_id           = 700
    node            = "randy"
    mapping_sync    = "vol-sync-iptv"
    mapping_restore = "vol-restore-iptv"
    cores           = 4
    memory          = 4096
    disk_size       = 32
    template_id     = 9011
  }
  o11y = {
    vm_id           = 1100
    node            = "randy"
    mapping_sync    = "vol-sync-o11y"
    mapping_restore = "vol-restore-o11y"
    cores           = 4
    memory          = 6144
    disk_size       = 80
    template_id     = 9011
    datastore_id    = "local-zfs"
  }
  cicd = {
    vm_id           = 1300
    node            = "randy"
    mapping_sync    = "vol-sync-cicd"
    mapping_restore = "vol-restore-cicd"
    cores           = 4
    memory          = 4096
    disk_size       = 50
    template_id     = 9011
  }
  staging = {
    vm_id           = 1400
    node            = "randy"
    mapping_sync    = "vol-sync-staging"
    mapping_restore = "vol-restore-staging"
    cores           = 2
    memory          = 2048
    disk_size       = 10
    template_id     = 9011
  }
  prod = {
    vm_id           = 1500
    node            = "randy"
    mapping_sync    = "vol-sync-prod"
    mapping_restore = "vol-restore-prod"
    cores           = 2
    memory          = 2048
    disk_size       = 10
    template_id     = 9011
  }
  gaming = {
    vm_id           = 1600
    node            = "randy"
    mapping_sync    = "vol-sync-gaming"
    mapping_restore = "vol-restore-gaming"
    cores           = 4
    memory          = 8192
    disk_size       = 30
    template_id     = 9011
  }
  kasm = {
    vm_id           = 1700
    node            = "randy"
    mapping_sync    = "vol-sync-kasm"
    mapping_restore = "vol-restore-kasm"
    cores           = 4
    memory          = 4096
    disk_size       = 80
    template_id     = 9011
  }
  registry = {
    vm_id           = 2400
    node            = "randy"
    mapping_sync    = "vol-sync-registry"
    mapping_restore = "vol-restore-registry"
    cores           = 4
    memory          = 4096
    disk_size       = 60
    template_id     = 9011
  }
  dmz = {
    vm_id           = 2500
    node            = "randy"
    mapping_sync    = "vol-sync-dmz"
    mapping_restore = "vol-restore-dmz"
    cores           = 1
    memory          = 1024
    disk_size       = 10
    template_id     = 9011
  }
}
