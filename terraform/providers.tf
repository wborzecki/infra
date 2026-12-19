terraform {
  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "5.14.0"
    }
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.126.0"
    }
  }
}

provider "vault" {
  address          = var.vault.addr
  skip_child_token = true # TODO: fix this (tokens)

  auth_login {
    path = "auth/approle/login"
    parameters = {
      role_id   = var.vault.role_id
      secret_id = var.vault.secret_id
    }
  }
}

provider "proxmox" {
  endpoint  = replace(var.pm.api_url, "/api2/json", "")
  api_token = "${var.pm.api_token_id}=${var.pm.api_token_secret}"
  insecure  = true
}
