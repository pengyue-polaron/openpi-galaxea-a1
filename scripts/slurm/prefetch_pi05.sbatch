#!/usr/bin/env bash
#SBATCH --job-name=pi05-prefetch
#SBATCH --account=torch_pr_1058_general
#SBATCH --partition=cpu_short
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --time=01:00:00
#SBATCH --output=/scratch/yp2841/slurm/%x-%j.out

set -euo pipefail

cd /scratch/yp2841/openpi
source scripts/slurm/openpi_env.sh

uv run python - <<'PY'
from openpi.shared import download

checkpoint = download.maybe_download("gs://openpi-assets/checkpoints/pi05_base/params")
tokenizer = download.maybe_download("gs://big_vision/paligemma_tokenizer.model", gs={"token": "anon"})

print(f"π0.5 checkpoint cached at: {checkpoint}")
print(f"PaliGemma tokenizer cached at: {tokenizer}")
PY
