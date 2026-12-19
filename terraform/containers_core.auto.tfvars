containers_core = {
  igpu = {
    vm_id            = 500
    node             = "randy"
    template_file_id = "local:vztmpl/rockylinux-10-default_20251001_amd64.tar.xz"
    cores            = 8
    memory           = 16384
    disk_size        = 120
    volume_sync      = "/srv/vol_sync/igpu"
    volume_restore   = "/srv/vol_restore/igpu"
  }
}
