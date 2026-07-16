#!/usr/bin/env bash

# Offline and disabled runs do not need credentials.
case "${WANDB_MODE:-online}" in
  offline|disabled)
    return 0
    ;;
  online)
    ;;
  *)
    echo "Unsupported WANDB_MODE=${WANDB_MODE}; use online, offline, or disabled." >&2
    return 1
    ;;
esac

secret_file="${WANDB_SECRETS_FILE:-/scratch/${USER}/.secrets/wandb.env}"
if [[ ! -f "${secret_file}" ]]; then
  echo "Missing ${secret_file}. Run scripts/slurm/configure_wandb_key.sh first." >&2
  return 1
fi

if [[ -n "$(find "${secret_file}" -prune -perm /077 -print)" ]]; then
  echo "Refusing to load ${secret_file}: expected mode 600 (no group/other access)." >&2
  return 1
fi

set -a
source "${secret_file}"
set +a

if [[ -z "${WANDB_API_KEY:-}" ]]; then
  echo "WANDB_API_KEY is missing from ${secret_file}." >&2
  return 1
fi
