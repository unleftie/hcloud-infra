variable "hcloud_token" {
  type        = string
  sensitive   = true
  description = "Hetzner Cloud API Token"
}

variable "service_name" {
  type        = string
  description = "Default Service/Org Name"
  default     = "acme"
}

variable "server_name3" {
  type    = string
  default = "server3"
}

variable "server_name6" {
  type    = string
  default = "server6"
}

variable "server_location" {
  type        = string
  default     = "nbg1"
  description = "Default Server Location"
}

variable "vpn_ports" {
  type        = list(number)
  default     = [5200]
  description = "VPN UDP Ports"

  validation {
    condition     = length([for port in var.vpn_ports : port if port >= 1 && port <= 65535]) == length(var.vpn_ports)
    error_message = "All vpn_ports must be valid port numbers between 1 and 65535."
  }
}

variable "ssh_whitelist_ips" {
  type        = list(string)
  sensitive   = true
  description = "CIDR blocks allowed to access SSH"

  validation {
    condition     = length(var.ssh_whitelist_ips) > 0 && alltrue([for ip in var.ssh_whitelist_ips : can(cidrhost(ip, 0))])
    error_message = "The ssh_whitelist_ips must be a non-empty list of valid CIDR blocks."
  }
}

variable "ssh_public_key_path" {
  type        = string
  description = "Name of existing SSH public key file"
  default     = "id_rsa.pub"
}

variable "network_cidr_block1" {
  type        = string
  default     = "10.10.0.0/16"
  description = "CIDR block for the network"
  validation {
    condition     = can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]{1,2}$", var.network_cidr_block1))
    error_message = "The network_cidr_block1 must be a valid CIDR block."
  }
}

variable "subnet_cidr_block1" {
  type        = string
  default     = "10.10.10.0/24"
  description = "CIDR block for the subnet"
  validation {
    condition     = can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]{1,2}$", var.subnet_cidr_block1))
    error_message = "The subnet_cidr_block1 must be a valid CIDR block."
  }
}

variable "labels" {
  type        = map(string)
  description = "Labels for all resources"
  default = {
    env = "dev"
    org = "acme"
  }
}
