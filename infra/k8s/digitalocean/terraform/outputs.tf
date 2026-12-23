output "kargo" {
  value     = module.kargo
  sensitive = true
}

output "kube_prometheus_stack" {
  value     = module.kube_prometheus_stack
  sensitive = true
}
