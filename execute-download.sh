#!/usr/bin/env bash
set -euo pipefail

# <repo_name> <repo_url> <chart_name> [chart_version] [output_dir] [extract]
# ./download.sh jetstack https://charts.jetstack.io cert-manager
# ./download.sh jetstack https://charts.jetstack.io trust-manager
# ./download.sh rancher https://releases.rancher.com/server-charts/latest rancher
# ./download.sh rook https://charts.rook.io/release rook-ceph
# ./download.sh cnpg https://cloudnative-pg.github.io/charts cloudnative-pg
# ./download.sh cnpg https://cloudnative-pg.github.io/charts cluster
# ./download.sh nvidia https://helm.ngc.nvidia.com/nvidia gpu-operator
# ./download.sh node-feature-discovery https://kubernetes-sigs.github.io/node-feature-discovery/charts node-feature-discovery 0.18.2
# ./download.sh open-telemetry https://open-telemetry.github.io/opentelemetry-helm-charts opentelemetry-kube-stack
# ./download.sh bitnami https://charts.bitnami.com/bitnami airflow
# ./download.sh strimzi https://strimzi.io/charts strimzi-kafka-operator
# ./download.sh polaris https://downloads.apache.org/polaris/helm-chart polaris