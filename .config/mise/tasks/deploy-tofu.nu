#!/usr/bin/env nu

def main [] {
    let tf_roots: list<string> = glob infra/roots/**/.terraform.lock.hcl
    | path dirname
    | path relative-to (pwd)
    | uniq
    | sort

    $tf_roots | each {|tf_dir|
        cd $tf_dir
        fnox exec -- tofu init
        fnox exec -- tofu apply
    }
}
