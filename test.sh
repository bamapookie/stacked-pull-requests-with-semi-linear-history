#!/usr/bin/env bash
# Sandbox test suites. Each layer of a stack adds a file under layers/.
set -euo pipefail
case ${1:-unit} in
  unit)
    for f in layers/*.txt; do
      [[ -s $f ]] || { echo "empty: $f"; exit 1; }
      ! grep -q FAIL "$f" || { echo "FAIL marker in $f"; exit 1; }
    done
    echo "unit: $(ls layers/*.txt | wc -l) layers ok" ;;
  integration)
    sleep 20 # stands in for an expensive suite
    cat layers/*.txt
    echo "integration ok" ;;
esac
