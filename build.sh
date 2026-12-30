#!/usr/bin/env bash
# Builds the sample and says what Docker already had.
set -euo pipefail
echo "S|build cache before|$(docker system df --format '{{.Type}} {{.TotalCount}}' | awk '/^Build Cache/{print $3}')"
echo "S|images before|$(docker images -q | sort -u | wc -l)"
docker build --progress=plain -t sample . 2>&1 | tee build.log
echo "S|steps found again|$(grep -c '^#[0-9]* CACHED' build.log || true)"
docker run --rm sample cat /version.txt /sum.txt
echo "S|end|ok"
