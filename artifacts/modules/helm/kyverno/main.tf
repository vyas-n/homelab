
# ref: https://artifacthub.io/packages/helm/kyverno/kyverno
resource "helm_release" "kyverno" {
  chart      = "kyverno"
  repository = "https://kyverno.github.io/kyverno"
  name       = "kyverno"
  namespace  = var.kubernetes_namespace
  version    = "3.10.0"
  lint       = true
  wait       = true

  values = concat(
    [
      # Sort the fileset to preserve the ordering of the values files
      for file in sort(fileset(path.module, "values/*.{yaml,yml}")) :
      # Decode & encode to remove yaml comments & formatting from diff calculations
      yamlencode(yamldecode(file("${path.module}/${file}")))
      ], [yamlencode({

    })]
  )
}
