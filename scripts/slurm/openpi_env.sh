#!/usr/bin/env bash

export TMPDIR="/scratch/${USER}/tmp"
export XDG_CACHE_HOME="/scratch/${USER}/.cache"
export UV_CACHE_DIR="/scratch/${USER}/.cache/uv"
export HF_HOME="/scratch/${USER}/.cache/huggingface"
export HUGGINGFACE_HUB_CACHE="${HF_HOME}/hub"
# The shared Torch egress IP is easily rate-limited by one Xet-token request
# per dataset file. Regular Hub downloads are more reliable for this dataset.
export HF_HUB_DISABLE_XET=1
# Transformers v5 removes this legacy variable and follows HF_HOME instead.
unset TRANSFORMERS_CACHE
export TORCH_HOME="/scratch/${USER}/.cache/torch"
export PIP_CACHE_DIR="/scratch/${USER}/.cache/pip"
export OPENPI_DATA_HOME="/scratch/${USER}/.cache/openpi"
export WANDB_DIR="/scratch/${USER}/wandb"
export WANDB_ENTITY="${WANDB_ENTITY:-yue-robotics}"
export WANDB_PROJECT="${WANDB_PROJECT:-nyush-galaxea-a1}"
export WANDB_JOB_TYPE="${WANDB_JOB_TYPE:-training}"

mkdir -p \
  "${TMPDIR}" \
  "${UV_CACHE_DIR}" \
  "${HF_HOME}" \
  "${TORCH_HOME}" \
  "${PIP_CACHE_DIR}" \
  "${OPENPI_DATA_HOME}" \
  "${WANDB_DIR}" \
  "/scratch/${USER}/slurm"
