#!/usr/bin/env bash
# Minimal test runner
set -u
BIN="$(cd "$(dirname "$0")/.." && pwd)/bin/sysinfo"
pass=0; fail=0
check() {
  local name="$1"; shift
  if "$@" >/dev/null 2>&1; then echo "PASS: $name"; pass=$((pass+1))
  else echo "FAIL: $name"; fail=$((fail+1)); fi
}
check "runs with no args"  "$BIN"
check "--help"             "$BIN" --help
check "--version"          "$BIN" --version
check "--json valid"       bash -c "'$BIN' --json | python3 -m json.tool"
check "bad option fails"   bash -c "! '$BIN' --bogus"
echo "Passed: $pass  Failed: $fail"
[ "$fail" -eq 0 ]
