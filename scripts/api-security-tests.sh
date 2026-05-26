#!/usr/bin/env bash
set -euo pipefail

TARGET_URL="${TARGET_URL:-http://127.0.0.1:30091}"

USER_TOKEN="${USER_TOKEN:-user-token}"
ADMIN_TOKEN="${ADMIN_TOKEN:-admin-token}"

pass() {
  echo "[PASS] $1"
}

fail() {
  echo "[FAIL] $1"
  exit 1
}

check_status() {
  local name="$1"
  local expected="$2"
  local method="$3"
  local path="$4"
  local auth="${5:-none}"

  local status

  if [ "$auth" = "user" ]; then
    status=$(curl -s -o /tmp/api-response.json -w "%{http_code}" -X "$method" \
      -H "Authorization: Bearer ${USER_TOKEN}" \
      "${TARGET_URL}${path}")
  elif [ "$auth" = "admin" ]; then
    status=$(curl -s -o /tmp/api-response.json -w "%{http_code}" -X "$method" \
      -H "Authorization: Bearer ${ADMIN_TOKEN}" \
      "${TARGET_URL}${path}")
  elif [ "$auth" = "invalid" ]; then
    status=$(curl -s -o /tmp/api-response.json -w "%{http_code}" -X "$method" \
      -H "Authorization: Bearer invalid-token" \
      "${TARGET_URL}${path}")
  else
    status=$(curl -s -o /tmp/api-response.json -w "%{http_code}" -X "$method" \
      "${TARGET_URL}${path}")
  fi

  if [ "$status" = "$expected" ]; then
    pass "$name returned HTTP $status"
  else
    echo "Response body:"
    cat /tmp/api-response.json || true
    echo
    fail "$name expected HTTP $expected but got HTTP $status"
  fi
}

echo "=============================================="
echo "API Security Tests"
echo "Target: ${TARGET_URL}"
echo "=============================================="

check_status "Health endpoint" "200" "GET" "/health"
check_status "Public endpoint" "200" "GET" "/api/public"

check_status "Private endpoint without token" "401" "GET" "/api/private"
check_status "Private endpoint with invalid token" "401" "GET" "/api/private" "invalid"
check_status "Private endpoint with user token" "200" "GET" "/api/private" "user"
check_status "Private endpoint with admin token" "200" "GET" "/api/private" "admin"

check_status "User 1 with user token" "200" "GET" "/api/users/1" "user"
check_status "User 2 with user token must be forbidden" "403" "GET" "/api/users/2" "user"
check_status "User 2 with admin token" "200" "GET" "/api/users/2" "admin"
check_status "User 999 with admin token" "404" "GET" "/api/users/999" "admin"

echo "=============================================="
echo "All API Security tests passed."
echo "=============================================="
