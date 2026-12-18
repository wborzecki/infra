terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.126.0"
    }
  }
}

provider "proxmox" {
  endpoint  = replace(var.pm.api_url, "/api2/json", "")
  api_token = "${var.pm.api_token_id}=${var.pm.api_token_secret}"
  insecure  = true
}
