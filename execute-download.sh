#!/usr/bin/env bash
set -euo pipefail

# <repo_name> <repo_url> <chart_name> [chart_version] [output_dir] [extract]
./download.sh jetstack https://charts.jetstack.io cert-manager
./download.sh rancher https://releases.rancher.com/server-charts/latest rancher
./download.sh rook https://charts.rook.io/release rook-ceph
./download.sh cnpg https://cloudnative-pg.github.io/charts cloudnative-pg
./download.sh cnpg https://cloudnative-pg.github.io/charts cluster
./download.sh nvidia https://helm.ngc.nvidia.com/nvidia gpu-operator