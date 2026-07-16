#!/usr/bin/env bash
#SBATCH --job-name=galaxea-norm
#SBATCH --account=torch_pr_1058_general
#SBATCH --partition=cpu_short
#SBATCH --cpus-per-task=16
#SBATCH --mem=96G
#SBATCH --time=06:00:00
#SBATCH --output=/scratch/yp2841/slurm/%x-%j.out

set -euo pipefail

cd /scratch/yp2841/openpi
source scripts/slurm/openpi_env.sh

uv run scripts/galaxea/prepare_dataset.py
uv run scripts/galaxea/run_with_lerobot_pyav.py \
  scripts/compute_norm_stats.py --config-name pi05_galaxea_a1_eef
