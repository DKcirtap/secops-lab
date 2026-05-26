#!/usr/bin/env bash
set -euo pipefail

REQ_FILE="${REQ_FILE:-api-lab/requirements.txt}"
REPORT_DIR="${REPORT_DIR:-sca-reports}"
REPORT_JSON="${REPORT_DIR}/pip-audit-report.json"

mkdir -p "$REPORT_DIR"

echo "=============================================="
echo "SCA Python Dependencies"
echo "Requirements: ${REQ_FILE}"
echo "Report: ${REPORT_JSON}"
echo "=============================================="

if [ ! -f "$REQ_FILE" ]; then
  echo "[FAIL] Requirements file not found: ${REQ_FILE}"
  exit 1
fi

python -m pip install --upgrade pip >/dev/null
python -m pip install pip-audit >/dev/null

echo "[INFO] Running pip-audit JSON report..."
set +e
pip-audit -r "$REQ_FILE" -f json -o "$REPORT_JSON"
status=$?
set -e

echo "$status" > "${REPORT_DIR}/pip-audit-exit-code.txt"

echo "[INFO] Running pip-audit human-readable output..."
pip-audit -r "$REQ_FILE" || true

if [ "$status" -ne 0 ]; then
  echo "[FAIL] pip-audit found vulnerable Python dependencies."
  exit "$status"
fi

echo "[PASS] No known vulnerable Python dependencies found."
