#!/usr/bin/env nu

def main [] {
    tflint --recursive --config=($env.PWD)/.tflint.hcl
}
