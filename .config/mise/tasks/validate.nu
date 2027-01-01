#!/usr/bin/env nu

def main [] {
    glob infra/**/*/.terraform.lock.hcl
    | path dirname
    | uniq
    | par-each {|tf_directory|
        tofu -chdir=($tf_directory) validate
    }
}
