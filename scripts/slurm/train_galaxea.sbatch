#!/usr/bin/env bash
#SBATCH --job-name=galaxea-pi05
#SBATCH --account=torch_pr_637_tandon_priority
#SBATCH --partition=a100_tandon
#SBATCH --gres=gpu:a100:4
#SBATCH --cpus-per-task=32
#SBATCH --mem=256G
#SBATCH --time=24:00:00
#SBATCH --output=/scratch/yp2841/slurm/%x-%j.out

set -euo pipefail

cd /scratch/yp2841/openpi
source scripts/slurm/openpi_env.sh
source scripts/slurm/load_wandb_secret.sh

export XLA_PYTHON_CLIENT_MEM_FRACTION=0.9

uv run scripts/galaxea/prepare_dataset.py
uv run scripts/galaxea/run_with_lerobot_pyav.py scripts/train.py pi05_galaxea_a1_eef \
  --exp-name="${EXP_NAME:-pi05-fruit-placement-eef-v1}" \
  --fsdp-devices=2 \
  "$@"
