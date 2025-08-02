
variable "server_name" {
  description = "Name of the VM."
  type        = string
  default     = "matrix-synapse-server"
}

variable "region" {
  description = "Linode region."
  type        = string
  default     = "us-east"
}

variable "image" {
  description = "VM image to use (e.g., linode/ubuntu22.04)."
  type        = string
  default     = "linode/ubuntu22.04"
}

variable "size" {
  description = "Linode plan type (e.g., g6-standard-2 for 2 vCPU, 4GB RAM)."
  type        = string
  default     = "g6-standard-2"
}

variable "admin_username" {
  description = "Admin username for the VM."
  type        = string
  default     = "ubuntu"
}

variable "admin_password" {
  description = "Admin password for the VM."
  type        = string
  default     = "Testing1@ECX.COM"
}

variable "domain" {
  description = "Domain name for the server."
  type        = string
  default     = "fidevops.xyz"
}

variable "linode_token" {
  description = "Linode API token"
  type        = string
}
