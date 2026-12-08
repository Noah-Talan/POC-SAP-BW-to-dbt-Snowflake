#!/usr/bin/env bash
set -uo pipefail

PRIMARY="https://pypi.org/simple"
MIRROR="https://pypi.tuna.tsinghua.edu.cn/simple"

pip install --upgrade pip --retries 3 -i "$PRIMARY" \
  || pip install --upgrade pip -i "$MIRROR" \
  || true

echo ">> Installing requirements from PyPI..."
if ! pip install --no-cache-dir --retries 3 --default-timeout=30 \
      -r requirements.txt -i "$PRIMARY"; then
  echo ">> PyPI unreachable, falling back to mirror..."
  pip install --no-cache-dir --retries 5 --default-timeout=60 \
    -r requirements.txt -i "$MIRROR" || exit 1
fi

echo ">> Installing dbt packages..."
for i in 1 2 3; do
  dbt deps && break
  echo "dbt deps failed (attempt $i), retrying in 5s..."
  sleep 5
done