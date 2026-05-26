#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${NAMESPACE:-lab-devsecops}"
REPORT_DIR="${REPORT_DIR:-runtime-reports}"

NGINX_URL="${NGINX_URL:-http://127.0.0.1:30090}"
API_URL="${API_URL:-http://127.0.0.1:30091}"

mkdir -p "$REPORT_DIR"

echo "=============================================="
echo "Infra/Runtime Security Inventory"
echo "Namespace: $NAMESPACE"
echo "Report dir: $REPORT_DIR"
echo "=============================================="

run_report() {
  local name="$1"
  shift

  echo "[INFO] Coletando: $name"
  {
    echo "# $name"
    echo
    "$@"
  } > "${REPORT_DIR}/${name}.txt" 2>&1 || true
}

run_report "01-nodes" kubectl get nodes -o wide
run_report "02-all-resources" kubectl -n "$NAMESPACE" get all -o wide
run_report "03-pods" kubectl -n "$NAMESPACE" get pods -o wide
run_report "04-services" kubectl -n "$NAMESPACE" get svc -o wide
run_report "05-endpointslices" kubectl -n "$NAMESPACE" get endpointslice -o wide
run_report "06-deployments" kubectl -n "$NAMESPACE" get deploy -o wide
run_report "07-images" kubectl -n "$NAMESPACE" get deploy -o jsonpath='{range .items[*]}{.metadata.name}{" -> "}{range .spec.template.spec.containers[*]}{.image}{" "}{end}{"\n"}{end}'
run_report "08-host-ports" sh -c "ss -tulpn | grep -E '30090|30091|6443|10250|5672|5432|15672' || true"

echo "[INFO] Validando Nginx LAB"
nginx_status="$(curl -s -o "${REPORT_DIR}/09-nginx-response.txt" -w "%{http_code}" "${NGINX_URL}")"
echo "$nginx_status" > "${REPORT_DIR}/09-nginx-status.txt"

if [ "$nginx_status" != "200" ]; then
  echo "[FAIL] Nginx LAB esperava HTTP 200, recebeu HTTP $nginx_status"
  exit 1
fi

echo "[INFO] Validando API LAB /health com GET"
api_status="$(curl -s -o "${REPORT_DIR}/10-api-health-response.txt" -w "%{http_code}" "${API_URL}/health")"
echo "$api_status" > "${REPORT_DIR}/10-api-health-status.txt"

if [ "$api_status" != "200" ]; then
  echo "[FAIL] API LAB /health esperava HTTP 200, recebeu HTTP $api_status"
  exit 1
fi

echo "[PASS] Inventário runtime coletado com sucesso."
echo "[PASS] Nginx LAB HTTP 200."
echo "[PASS] API LAB /health HTTP 200."
