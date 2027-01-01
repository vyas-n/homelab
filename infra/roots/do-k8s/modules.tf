
module "argo_cd" {
  source = "../../../artifacts/modules/helm/argo-cd"

  kubernetes_namespace = kubernetes_namespace_v1.ns["argo-cd"].id
  ingress_annotations  = module.tailscale_operator.ingress_annotations
  ingress_class        = module.tailscale_operator.ingress_class
  ingress_host         = "argocd-do"
  ingress_domain       = "argocd-do.tail5c72f1.ts.net"
}

module "argo_rollouts" {
  source = "../../../artifacts/modules/helm/argo-rollouts"

  kubernetes_namespace = kubernetes_namespace_v1.ns["argo-rollouts"].id
  ingress_annotations  = module.tailscale_operator.ingress_annotations
  ingress_class        = module.tailscale_operator.ingress_class
  ingress_host         = "argo-rollouts-do"
  ingress_domain       = "argo-rollouts-do.tail5c72f1.ts.net"
}

module "tailscale_operator" {
  source = "../../../artifacts/modules/helm/tailscale-operator"

  kubernetes_namespace = kubernetes_namespace_v1.ns["tailscale"].id
}

module "cert_manager" {
  source = "../../../artifacts/modules/helm/cert-manager"

  kubernetes_namespace = kubernetes_namespace_v1.ns["cert-manager"].id
}

module "kargo" {
  source = "../../../artifacts/modules/helm/kargo"

  kubernetes_namespace = kubernetes_namespace_v1.ns["kargo"].id
  ingress_annotations  = module.tailscale_operator.ingress_annotations
  ingress_class        = module.tailscale_operator.ingress_class
  ingress_domain       = "kargo-do.tail5c72f1.ts.net"

  # https://docs.kargo.io/operator-guide/basic-installation#prerequisites
  depends_on = [
    module.cert_manager,
    module.argo_cd,
    module.argo_rollouts
  ]
}

module "kube_prometheus_stack" {
  source = "../../../artifacts/modules/helm/kube-prometheus-stack"

  storage_class_name = "do-block-storage"

  kubernetes_namespace = kubernetes_namespace_v1.ns["kube-prometheus-stack"].id
  ingress_annotations  = module.tailscale_operator.ingress_annotations
  ingress_class        = module.tailscale_operator.ingress_class
  ingress_hosts = {
    grafana = "grafana-do"
  }
  ingress_domains = {
    grafana = "grafana-do.tail5c72f1.ts.net"
  }

  depends_on = [
    module.cert_manager,
    module.metrics_server,
  ]
}

module "metrics_server" {
  source = "../../../artifacts/modules/helm/metrics-server"

  kubernetes_namespace = kubernetes_namespace_v1.ns["metrics-server"].id

  depends_on = [
    module.cert_manager,
  ]
}

module "kyverno" {
  source = "../../../artifacts/modules/helm/kyverno"

  kubernetes_namespace = kubernetes_namespace_v1.ns["kyverno"].id

  depends_on = []
}

module "policy_reporter" {
  source = "../../../artifacts/modules/helm/policy-reporter"

  ingress_annotations  = module.tailscale_operator.ingress_annotations
  ingress_class        = module.tailscale_operator.ingress_class
  ingress_domain       = "policy-reporter-do.tail5c72f1.ts.net"
  kubernetes_namespace = kubernetes_namespace_v1.ns["policy-reporter"].id

  depends_on = []
}
