# ref: https://artifacthub.io/packages/helm/policy-reporter/policy-reporter
resource "helm_release" "policy_reporter" {
  chart      = "policy-reporter"
  repository = "https://kyverno.github.io/policy-reporter"
  name       = "policy-reporter"
  namespace  = var.kubernetes_namespace
  version    = "3.11.2"
  lint       = true
  wait       = true

  values = concat(
    [
      # Sort the fileset to preserve the ordering of the values files
      for file in sort(fileset(path.module, "values/*.{yaml,yml}")) :
      # Decode & encode to remove yaml comments & formatting from diff calculations
      yamlencode(yamldecode(file("${path.module}/${file}")))
      ], [yamlencode({
        ui = {
          ingress = {
            enabled     = true
            className   = var.ingress_class
            annotations = var.ingress_annotations
            hosts = [{
              host = var.ingress_domain
              paths = [{
                path     = "/"
                pathType = "ImplementationSpecific"
              }]
            }]
            tls = [{
              secretName = "policy-reporter-tls"
              hosts = [
                var.ingress_domain
              ]
            }]
          }
        }
  })])
}
