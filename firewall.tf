resource "hcloud_firewall" "internal" {
  name   = "${var.service_name}-firewall-internal"
  labels = var.labels

  rule {
    direction  = "in"
    protocol   = "icmp"
    source_ips = [var.network_cidr_block1]
  }

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "any"
    source_ips = [var.network_cidr_block1]
  }

  rule {
    direction  = "in"
    protocol   = "udp"
    port       = "any"
    source_ips = [var.network_cidr_block1]
  }

  rule {
    direction  = "in"
    protocol   = "gre"
    source_ips = [var.network_cidr_block1]
  }

  rule {
    direction  = "in"
    protocol   = "esp"
    source_ips = [var.network_cidr_block1]
  }
}

resource "hcloud_firewall" "vpn" {
  name   = "${var.service_name}-firewall-vpn"
  labels = var.labels

  dynamic "rule" {
    for_each = var.vpn_ports

    content {
      direction  = "in"
      protocol   = "udp"
      source_ips = ["0.0.0.0/0", "::/0"]
      port       = rule.value
    }
  }
}

resource "hcloud_firewall" "ssh_whitelist" {
  name   = "${var.service_name}-firewall-ssh-whitelist"
  labels = var.labels

  rule {
    direction  = "in"
    protocol   = "tcp"
    source_ips = var.ssh_whitelist_ips
    port       = "22"
  }
}

resource "hcloud_firewall" "web" {
  name   = "${var.service_name}-firewall-web"
  labels = var.labels

  rule {
    direction  = "in"
    protocol   = "tcp"
    source_ips = ["0.0.0.0/0", "::/0"]
    port       = "80"
  }
  rule {
    direction  = "in"
    protocol   = "tcp"
    source_ips = ["0.0.0.0/0", "::/0"]
    port       = "443"
  }
}
