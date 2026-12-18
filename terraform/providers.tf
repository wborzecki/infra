terraform {
  required_providers {
    # telmate = {
    #   source  = "Telmate/proxmox"
    #   version = "3.0.2-rc10"
    # }
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.126.0"
    }
  }
}

# provider "telmate" {
#   pm_tls_insecure     = true
#   pm_api_url          = var.pm_api_url
#   pm_api_token_id     = var.pm_api_token_id
#   pm_api_token_secret = var.pm_api_token_secret

#   pm_debug      = true
#   pm_log_enable = true
#   pm_log_file   = "terraform-plugin-proxmox.log"
#   pm_log_levels = {
#     _default    = "debug"
#     _capturelog = ""
#   }
# }

provider "proxmox" {
  endpoint  = replace(var.pm_api_url, "/api2/json", "")
  api_token = "${var.pm_api_token_id}=${var.pm_api_token_secret}"
  insecure  = true
}

###
### --- vars ---
###
variable "pm_api_url" {
  description = "Proxmox API url"
  type        = string
  sensitive   = true
}

variable "pm_api_token_secret" {
  description = "Proxmox API token secret"
  type        = string
  sensitive   = true
}

variable "pm_api_token_id" {
  description = "Proxmox API token id"
  type        = string
  sensitive   = true
}
