#!/usr/bin/env bash
# Switch active Terraform cloud context for plan/apply workflows.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

CLOUD="${1:-}"
VALID_CLOUDS=("aws" "gcp" "azure")

usage() {
  echo "Usage: $0 <aws|gcp|azure>"
  echo "Sets CLOUD_TARGET in .cloud-target for Makefile and CI helpers."
  exit 1
}

if [[ -z "${CLOUD}" ]]; then
  usage
fi

valid=false
for c in "${VALID_CLOUDS[@]}"; do
  if [[ "${CLOUD}" == "${c}" ]]; then
    valid=true
    break
  fi
done

if [[ "${valid}" != "true" ]]; then
  echo "Error: unknown cloud '${CLOUD}'. Must be one of: ${VALID_CLOUDS[*]}"
  usage
fi

TARGET_FILE="${ROOT_DIR}/.cloud-target"
echo "${CLOUD}" > "${TARGET_FILE}"

echo "Active cloud set to: ${CLOUD}"
echo "Terraform directory: ${ROOT_DIR}/${CLOUD}"
echo ""
echo "Next steps:"
echo "  make init-${CLOUD}"
echo "  make plan CLOUD=${CLOUD}"
echo "  make apply CLOUD=${CLOUD}"
