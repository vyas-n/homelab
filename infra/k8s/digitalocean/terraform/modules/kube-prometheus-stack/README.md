# Kube Prometheus Stack module

## Requirements

| Name       | Version   |
|------------|-----------|
| terraform  | >= 1.11.0 |
| helm       | >= 3.0.2  |
| kubernetes | >= 3.2.1  |

## Providers

| Name       | Version  |
|------------|----------|
| helm       | >= 3.0.2 |
| kubernetes | >= 3.2.1 |
| random     | n/a      |

## Resources

| Name                                                                                                                                     | Type     |
|------------------------------------------------------------------------------------------------------------------------------------------|----------|
| [helm_release.kube_prometheus_stack](https://registry.terraform.io/providers/hashicorp/helm/latest/docs/resources/release)               | resource |
| [kubernetes_secret_v1.admin_account_creds](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/secret_v1) | resource |
| [random_password.admin_password](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/password)                | resource |

## Inputs

| Name                  | Description                         | Type                           | Default | Required |
|-----------------------|-------------------------------------|--------------------------------|---------|:--------:|
| ingress\_annotations  | n/a                                 | `map(string)`                  | n/a     |   yes    |
| ingress\_class        | n/a                                 | `string`                       | n/a     |   yes    |
| ingress\_domains      | example format: grafana.example.com | `object({ grafana = string })` | n/a     |   yes    |
| ingress\_hosts        | example format: grafana             | `object({ grafana = string })` | n/a     |   yes    |
| kubernetes\_namespace | n/a                                 | `string`                       | n/a     |   yes    |
| storage\_class\_name  | n/a                                 | `string`                       | n/a     |   yes    |

## Outputs

| Name            | Description |
|-----------------|-------------|
| admin\_password | n/a         |
