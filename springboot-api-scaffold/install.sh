#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}/.trae/skills/springboot-api-scaffold"

mkdir -p "${HOME}/.trae/skills"
rm -rf "${TARGET_DIR}"
cp -R "${SCRIPT_DIR}" "${TARGET_DIR}"

echo "Installed skill to: ${TARGET_DIR}"
echo "Restart the IDE or refresh the skills list if needed."
