#!/usr/bin/env bash
set -euo pipefail

# =========================
# Usage
# =========================
usage() {
  echo "Usage:"
  echo "  $0 <repo_name> <repo_url> <chart_name> [chart_version] [output_dir] [extract]"
  echo ""
  echo "Arguments:"
  echo "  repo_name      Helm repo name (e.g. jetstack)"
  echo "  repo_url       Helm repo URL"
  echo "  chart_name     Chart name (e.g. cert-manager)"
  echo "  chart_version  (optional) specific version"
  echo "  output_dir     (optional) default: ./charts"
  echo "  extract        (optional) true/false, default: false"
  exit 1
}

# =========================
# Input parsing
# =========================
if [[ $# -lt 3 ]]; then
  usage
fi

HELM_BIN="./bin/helm.exe"

REPO_NAME="$1"
REPO_URL="$2"
CHART_NAME="$3"
CHART_VERSION="${4:-}"
OUTPUT_DIR="${5:-./charts}"
EXTRACT="${6:-false}"

mkdir -p "$OUTPUT_DIR"

# =========================
# Add repo
# =========================
echo "==> Adding Helm repo: $REPO_NAME"
${HELM_BIN} repo add "$REPO_NAME" "$REPO_URL" 2>/dev/null || true

echo "==> Updating Helm repos"
${HELM_BIN} repo update

# =========================
# Build pull command
# =========================
PULL_CMD=("${HELM_BIN}" "pull" "$REPO_NAME/$CHART_NAME" "--destination" "$OUTPUT_DIR")

if [[ -n "$CHART_VERSION" ]]; then
  PULL_CMD+=("--version" "$CHART_VERSION")
fi

echo "==> Downloading chart: $REPO_NAME/$CHART_NAME"
"${PULL_CMD[@]}"

# =========================
# Extract (optional)
# =========================
if [[ "$EXTRACT" == "true" ]]; then
  echo "==> Extracting chart"
  tar -xzf "$OUTPUT_DIR/$CHART_NAME"-*.tgz -C "$OUTPUT_DIR"
fi

echo "==> Done"