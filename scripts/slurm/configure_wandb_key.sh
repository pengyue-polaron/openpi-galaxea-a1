#!/usr/bin/env bash

set -euo pipefail

secret_dir="/scratch/${USER}/.secrets"
secret_file="${secret_dir}/wandb.env"

install -d -m 700 "${secret_dir}"
read -r -s -p "Paste WANDB_API_KEY (input is hidden): " api_key
printf '\n'

if [[ -z "${api_key}" ]]; then
  echo "Refusing to save an empty API key." >&2
  exit 1
fi

umask 077
tmp_file="$(mktemp "${secret_dir}/.wandb.env.XXXXXX")"
trap 'rm -f "${tmp_file}"' EXIT
printf 'WANDB_API_KEY=%q\n' "${api_key}" > "${tmp_file}"
chmod 600 "${tmp_file}"
mv "${tmp_file}" "${secret_file}"
trap - EXIT
unset api_key

echo "Saved W&B credential to ${secret_file} (mode 600)."
