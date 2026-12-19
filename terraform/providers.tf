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

variable "vault" {
  type = object({
    addr      = string
    role_id   = string
    secret_id = string
  })
  sensitive = true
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
  endpoint  = replace(local.pm.api_url, "/api2/json", "")
  api_token = "${local.pm.api_token_id}=${local.pm.api_token_secret}"
  insecure  = true
}
