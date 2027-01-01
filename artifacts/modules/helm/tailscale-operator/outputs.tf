output "ingress_class" {
  value = var.ingress_class
}

output "tailscale_proxy_group" {
  value = var.tailscale_ingress_proxy_group
}

output "ingress_annotations" {
  value = {
    "tailscale.com/proxy-group" : var.tailscale_ingress_proxy_group
  }
}
