#!/usr/bin/env bash
set -euo pipefail

export PYTHONUNBUFFERED=1
export PIP_PROGRESS_BAR=on

MIRROR="https://pypi.tuna.tsinghua.edu.cn/simple"
LOG=".devcontainer/setup.log"

{
  echo "=============================================="
  echo ">> [1/3] Upgrading pip"
  echo "=============================================="
  pip install --upgrade pip --no-cache-dir -i "$MIRROR" --progress-bar on

  echo "=============================================="
  echo ">> [2/3] Installing requirements (verbose)"
  echo "=============================================="
  pip install --no-cache-dir --retries 5 --default-timeout=60 \
    -r requirements.txt -i "$MIRROR" -v --progress-bar on

  echo "=============================================="
  echo ">> [3/3] Installing dbt packages"
  echo "=============================================="
  for i in 1 2 3; do
    dbt deps && break
    echo "dbt deps failed (attempt $i), retrying in 5s..."
    sleep 5
  done

  echo ">> Setup complete. Installed versions:"
  dbt --version
} 2>&1 | tee "$LOG"