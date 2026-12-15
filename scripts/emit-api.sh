#!/usr/bin/env bash
# Extract API IR from dns source comments (`///` / `//!`) → target/doc-kya/api.json.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [[ -n "${KYANOS_BIN:-}" ]]; then
  run_kyanos() { "$KYANOS_BIN" "$@"; }
elif command -v kyanos >/dev/null 2>&1; then
  run_kyanos() { kyanos "$@"; }
elif [[ -x "${ROOT}/../../kyanoslang_org/kyanos/target/release/kyanos" ]]; then
  run_kyanos() { "${ROOT}/../../kyanoslang_org/kyanos/target/release/kyanos" "$@"; }
else
  echo "error: kyanos not found (set KYANOS_BIN)" >&2
  exit 1
fi

mkdir -p target/doc-kya
run_kyanos doc \
  --manifest-path testdata/doc_consumer/kyanos.toml \
  --emit-api target/doc-kya/api.raw.json

python3 - <<'PY'
import json
from pathlib import Path

raw = json.loads(Path("target/doc-kya/api.raw.json").read_text())
if isinstance(raw, dict) and "modules" in raw:
    mods = raw["modules"]
    envelope = {
        "api_ir_version": int(raw.get("api_ir_version", 1)),
        "generator": raw.get(
            "generator", {"name": "kyanos-doc", "version": ""}
        ),
        "modules": [],
    }
else:
    mods = raw
    envelope = {
        "api_ir_version": 1,
        "generator": {"name": "kyanos-doc", "version": ""},
        "modules": [],
    }
kept = [
    m
    for m in mods
    if m.get("module") == "dns" or str(m.get("module", "")).startswith("dns::")
]
envelope["modules"] = kept
Path("target/doc-kya/api.json").write_text(json.dumps(envelope, indent=2) + "\n")
syms = sum(len(m.get("symbols") or []) for m in kept)
print(f"emit-api: {len(kept)} module(s), {syms} symbol(s) → target/doc-kya/api.json")
if not any(m.get("module") == "dns" for m in kept):
    raise SystemExit("emit-api: expected module `dns`")
undoc = [
    f"{m['module']}::{s['name']}"
    for m in kept
    for s in (m.get("symbols") or [])
    if not (s.get("docs") or "").strip()
]
if undoc:
    raise SystemExit(
        "emit-api: undocumented public symbols (add ///):\n  " + "\n  ".join(undoc)
    )
PY
rm -f target/doc-kya/api.raw.json

# Markdown SoT for GitHub (docs/api/*.md)
KDOCS_BIN="${KYANOS_DOCS:-}"
if [[ -z "$KDOCS_BIN" ]]; then
  if [[ -x "${ROOT}/../../kyanoslang_org/kdocs/dist/kdocs" ]]; then
    KDOCS_BIN="${ROOT}/../../kyanoslang_org/kdocs/dist/kdocs"
  elif command -v kdocs >/dev/null 2>&1; then
    KDOCS_BIN="kdocs"
  fi
fi
if [[ -z "${KDOCS_BIN}" ]]; then
  echo "error: kdocs not found for api-md (set KYANOS_DOCS)" >&2
  exit 1
fi
"$KDOCS_BIN" api-md --from target/doc-kya/api.json --out docs/api --clean
