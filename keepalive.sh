#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/.env"

if [[ ! -f "$ENV_FILE" ]]; then
  echo "Error: .env file not found at $ENV_FILE" >&2
  exit 1
fi

set -a
source "$ENV_FILE"
set +a

if [[ -z "${SUPABASE_URL:-}" || -z "${SUPABASE_ANON_KEY:-}" ]]; then
  echo "Error: SUPABASE_URL and SUPABASE_ANON_KEY must be set in .env" >&2
  exit 1
fi

RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" \
  "${SUPABASE_URL}/rest/v1/" \
  -H "apikey: ${SUPABASE_ANON_KEY}" \
  -H "Authorization: Bearer ${SUPABASE_ANON_KEY}")

if [[ "$RESPONSE" -ge 200 && "$RESPONSE" -lt 500 ]]; then
  echo "$(date -Iseconds) - Keepalive successful (HTTP $RESPONSE)"
else
  echo "$(date -Iseconds) - Keepalive failed (HTTP $RESPONSE)" >&2
  exit 1
fi
