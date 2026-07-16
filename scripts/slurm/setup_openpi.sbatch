#!/usr/bin/env bash
#SBATCH --job-name=openpi-setup
#SBATCH --account=torch_pr_1058_general
#SBATCH --partition=cpu_short
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --time=04:00:00
#SBATCH --output=/scratch/yp2841/slurm/%x-%j.out

set -euo pipefail

cd /scratch/yp2841/openpi
source scripts/slurm/openpi_env.sh

git submodule update --init --recursive
GIT_LFS_SKIP_SMUDGE=1 uv sync --python 3.11
GIT_LFS_SKIP_SMUDGE=1 uv pip install -e .

uv run python - <<'PY'
import jax
import lerobot
import openpi
import torch

print("openpi:", openpi.__file__)
print("lerobot:", lerobot.__file__)
print("jax:", jax.__version__)
print("torch:", torch.__version__)
PY
