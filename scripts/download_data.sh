#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."   # always run from the repo root, wherever it's called from

BASE=https://github.com/amazon-science/esci-data/raw/main/shopping_queries_dataset
mkdir -p data/raw
for f in shopping_queries_dataset_products.parquet shopping_queries_dataset_examples.parquet; do
  curl -L --fail -o "data/raw/$f" "$BASE/$f"
done
ls -lh data/raw
