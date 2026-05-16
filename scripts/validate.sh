#!/usr/bin/env bash
set -euo pipefail

mapfile -t files < <(find argocd backends sources pipelines releases -type f \( -name "*.yaml" -o -name "*.yml" \) | sort)

ruby -e 'require "yaml"; ARGV.each { |file| YAML.load_stream(File.read(file)) }' "${files[@]}"

echo "Argo pattern YAML syntax parsed successfully."
