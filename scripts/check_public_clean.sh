#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
cd "$ROOT"

fail=0

check_no_matches() {
  local description="$1"
  shift
  if "$@"; then
    echo "FAIL: $description"
    fail=1
  else
    echo "OK: $description"
  fi
}

echo "Checking public-clean status in: $ROOT"

# Data directories should not contain public proposal material or generated outputs.
if find proposal_pdfs -type f ! -name '.gitkeep' | grep -q .; then
  echo "FAIL: proposal_pdfs contains non-placeholder files"
  find proposal_pdfs -type f ! -name '.gitkeep'
  fail=1
else
  echo "OK: proposal_pdfs contains no public proposal files"
fi

if find proposal_texts -type f ! -name '.gitkeep' | grep -q .; then
  echo "FAIL: proposal_texts contains non-placeholder files"
  find proposal_texts -type f ! -name '.gitkeep'
  fail=1
else
  echo "OK: proposal_texts contains no extracted proposal text"
fi

if find outputs -type f ! -name '.gitkeep' | grep -q .; then
  echo "FAIL: outputs contains generated files"
  find outputs -type f ! -name '.gitkeep'
  fail=1
else
  echo "OK: outputs contains no generated review or prompt-dump files"
fi

# Avoid accidentally committing local task manifests.
if [[ -f review_tasks.csv || -f review_tasks.local.csv ]]; then
  echo "FAIL: local task manifest present (review_tasks.csv or review_tasks.local.csv)"
  ls -l review_tasks.csv review_tasks.local.csv 2>/dev/null || true
  fail=1
else
  echo "OK: no local task manifest present"
fi

# Scan tracked/configurable text for common private-data indicators.
SCAN_GLOBS=(
  --hidden
  --glob '!.git'
  --glob '!proposal_pdfs/.gitkeep'
  --glob '!proposal_texts/.gitkeep'
  --glob '!outputs/.gitkeep'
  --glob '!scripts/check_public_clean.sh'
)

check_no_matches "no local absolute/private paths" \
  rg -n "(/home/|/Users/|Documents/projects|proposal_work|representative_group_pdfs)" "${SCAN_GLOBS[@]}" .

check_no_matches "no prompt/provider debug dumps referenced" \
  rg -n "prompt_context_dump|before_provider_request|encrypted_content" "${SCAN_GLOBS[@]}" .

check_no_matches "no email addresses" \
  rg -n "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}" "${SCAN_GLOBS[@]}" .

check_no_matches "no Hebrew text" \
  rg -n "[\\p{Hebrew}]" "${SCAN_GLOBS[@]}" .

if [[ "$fail" -ne 0 ]]; then
  echo "Public-clean check failed. Review the findings above before publishing."
  exit 1
fi

echo "Public-clean check passed. Human review is still required before publication."
