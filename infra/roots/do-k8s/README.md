# DigitalOcean do-k8s Root

## Requirements

| Name         | Version   |
|--------------|-----------|
| terraform    | >= 1.11.0 |
| argocd       | >= 7.18.0 |
| digitalocean | >= 2.67.0 |
| helm         | >= 3.0.2  |
| kubectl      | >= 1.19.0 |
| kubernetes   | >= 2.38.0 |
| random       | >= 3.9.1  |
| tailscale    | >= 0.22.0 |

## Providers

| Name         | Version |
|--------------|---------|
| digitalocean | 2.113.0 |
| kubernetes   | 3.6.0   |

## Modules

| Name                    | Source                                                | Version |
|-------------------------|-------------------------------------------------------|---------|
| argo\_cd                | ../../../artifacts/modules/helm/argo-cd               | n/a     |
| argo\_rollouts          | ../../../artifacts/modules/helm/argo-rollouts         | n/a     |
| cert\_manager           | ../../../artifacts/modules/helm/cert-manager          | n/a     |
| kargo                   | ../../../artifacts/modules/helm/kargo                 | n/a     |
| kube\_prometheus\_stack | ../../../artifacts/modules/helm/kube-prometheus-stack | n/a     |
| kyverno                 | ../../../artifacts/modules/helm/kyverno               | n/a     |
| metrics\_server         | ../../../artifacts/modules/helm/metrics-server        | n/a     |
| policy\_reporter        | ../../../artifacts/modules/helm/policy-reporter       | n/a     |
| tailscale\_operator     | ../../../artifacts/modules/helm/tailscale-operator    | n/a     |

## Resources

| Name                                                                                                                                                    | Type        |
|---------------------------------------------------------------------------------------------------------------------------------------------------------|-------------|
| [kubernetes_manifest.harbor_kargo_project](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/manifest)                 | resource    |
| [kubernetes_manifest.homepage_kargo_project](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/manifest)               | resource    |
| [kubernetes_namespace_v1.ns](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/namespace_v1)                           | resource    |
| [digitalocean_kubernetes_cluster.do_k8s](https://registry.terraform.io/providers/digitalocean/digitalocean/latest/docs/data-sources/kubernetes_cluster) | data source |

## Outputs

| Name                    | Description |
|-------------------------|-------------|
| kargo                   | n/a         |
| kube\_prometheus\_stack | n/a         |
