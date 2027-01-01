#!/usr/bin/env -S fnox run nu

def main [] {
    zizmor --persona=auditor .

    tflint --recursive --config=($env.PWD)/.tflint.hcl
}
