#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
"${CC:-gcc}" -std=c17 -Wall -Wextra -Werror -c core/marketdata/price.c -o "$tmp/price.o"
"${CXX:-g++}" -std=c++23 -Wall -Wextra -Werror -Icore/marketdata tests/unit/core_smoke.cpp "$tmp/price.o" -o "$tmp/test"
"$tmp/test"
for app in api-server market-engine order-service; do
    "${CXX:-g++}" -std=c++23 -Wall -Wextra -Werror "apps/$app/main.cpp" -o "$tmp/$app"
    "$tmp/$app"
done
echo "Baseline smoke tests passed."
