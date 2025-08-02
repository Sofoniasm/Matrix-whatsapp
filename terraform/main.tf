terraform {
  required_providers {
    linode = {
      source  = "linode/linode"
      version = ">= 2.0.0"
    }
  }
  # End of linode_instance resource
}

provider "linode" {
  token = var.linode_token
}

resource "linode_instance" "matrix_server" {
  root_pass = var.admin_password
  label     = var.server_name
  region    = var.region
  type      = var.size
  image     = var.image
  authorized_users = []
  private_ip = false
  stackscript_id = null
  tags = ["matrix", "whatsapp"]
  booted = true
  backups_enabled = false
  watchdog_enabled = true
}


