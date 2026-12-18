# mkdir -p /srv/vol_sync/{unifi,traefik,ha,home,otbr,iptv,o11y,cicd,staging,prod,gaming,kasm,registry,dmz}
# mkdir -p /srv/vol_restore/{unifi,traefik,ha,home,otbr,iptv,o11y,cicd,staging,prod,gaming,kasm,registry,dmz}
locals {
  storage_base_path = "/srv"

  vm_shares = {
    # sync
    "vol-sync-unifi" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/unifi"
    },
    "vol-sync-traefik" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/traefik"
    },
    "vol-sync-ha" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/ha"
    },
    "vol-sync-home" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/home"
    },
    "vol-sync-otbr" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/otbr"
    },
    "vol-sync-iptv" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/iptv"
    },
    "vol-sync-o11y" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/o11y"
    },
    "vol-sync-cicd" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/cicd"
    },
    "vol-sync-staging" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/staging"
    },
    "vol-sync-prod" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/prod"
    },
    "vol-sync-gaming" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/gaming"
    },
    "vol-sync-kasm" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/kasm"
    },
    "vol-sync-registry" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/registry"
    },
    "vol-sync-dmz" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_sync/dmz"
    },

    # restore
    "vol-restore-unifi" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/unifi"
    },
    "vol-restore-traefik" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/traefik"
    },
    "vol-restore-ha" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/ha"
    },
    "vol-restore-home" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/home"
    },
    "vol-restore-otbr" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/otbr"
    },
    "vol-restore-iptv" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/iptv"
    },
    "vol-restore-o11y" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/o11y"
    },
    "vol-restore-cicd" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/cicd"
    },
    "vol-restore-staging" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/staging"
    },
    "vol-restore-prod" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/prod"
    },
    "vol-restore-gaming" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/gaming"
    },
    "vol-restore-kasm" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/kasm"
    },
    "vol-restore-registry" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/registry"
    },
    "vol-restore-dmz" = {
      node = "randy"
      path = "${local.storage_base_path}/vol_restore/dmz"
    }

  }
}

resource "proxmox_hardware_mapping_dir" "shares" {
  for_each = local.vm_shares

  # provider = bpg
  name     = each.key

  map = [
    {
      node = each.value.node
      path = each.value.path
    }
  ]
}