#!/usr/bin/env nu

def main [] {
    let tf_roots: list<string> = glob ./**/.terraform.lock.hcl
    | path dirname
    | path relative-to (pwd)
    | uniq
    | sort

    let filter: list<string> = [
        "infra/k8s/homezone/terraform",
        "infra/proxmox/terraform"
        "infra/secrets/terraform"
    ]

    $tf_roots | where { $in not-in $filter} | each {|tf_dir|
        cd $tf_dir
        fnox exec -- tofu init
        fnox exec -- tofu apply
    }
}
