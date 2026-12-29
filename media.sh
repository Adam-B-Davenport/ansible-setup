#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

command -v ansible-playbook >/dev/null 2>&1 || {
  echo "ansible-playbook is required but was not found in PATH" >&2
  exit 127
}

ansible-playbook media.yml --vault-id "$HOME/.ansible/setup" -i inventories/main "$@"
