#!/usr/bin/env nu
# [MISE] depends_post = ["format"]
# [MISE] outputs = ["**/README.md"]
# [MISE] sources = ["**/*.tf", "**/.terraform.lock.hcl"]

def main [] {
    glob infra/**/*.tf
    | path dirname
    | uniq
    | par-each {|tf_directory|
        terraform-docs markdown $tf_directory
    }
}
