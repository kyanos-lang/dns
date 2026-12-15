#!/usr/bin/env bash
# Build package docs: comments → API IR → docs/api/*.md → optional HTML/PDF.
# Uses doc.toml [[extractors]] → emit-api.sh (includes kdocs api-md), then kdocs build.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [[ -n "${KYANOS_BIN:-}" ]]; then
  export PATH="$(dirname "$KYANOS_BIN"):$PATH"
elif [[ -x "${ROOT}/../../kyanoslang_org/kyanos/target/release/kyanos" ]]; then
  export PATH="${ROOT}/../../kyanoslang_org/kyanos/target/release:$PATH"
fi

KDOCS_BIN="${KYANOS_DOCS:-}"
if [[ -z "$KDOCS_BIN" ]]; then
  if [[ -x "${ROOT}/../../kyanoslang_org/kdocs/dist/kdocs" ]]; then
    KDOCS_BIN="${ROOT}/../../kyanoslang_org/kdocs/dist/kdocs"
  elif command -v kdocs >/dev/null 2>&1; then
    KDOCS_BIN="kdocs"
  fi
fi

if [[ -z "${KDOCS_BIN}" ]]; then
  echo "error: kdocs not found (set KYANOS_DOCS)" >&2
  exit 1
fi

export KYANOS_DOCS="$KDOCS_BIN"
echo "==> kdocs build (extractor: emit-api + api-md → docs/api/*.md)"
"$KDOCS_BIN" build
test -f docs/api/index.md
test -f docs/api/dns.md
test -f docs/api/dns_error.md
test -f dist/api/dns.html
test -f dist/api/dns_error.html || test -f dist/api/dns_rr.html || true
echo "docs-api: ok → docs/api/*.md (GitHub) + dist/index.html (HTML API tab)"
