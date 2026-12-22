#!/bin/sh

set -eu

repo_dir="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
tmp_parent="${TMPDIR:-/tmp}"
tmp_parent="${tmp_parent%/}"
tmpdir="$(mktemp -d "$tmp_parent/vv-test.XXXXXX")"

cleanup() {
  case "$tmpdir" in
    "$tmp_parent"/vv-test.*)
      rm -rf "$tmpdir"
      ;;
  esac
}

trap cleanup EXIT INT TERM

assert_eq() {
  expected="$1"
  actual="$2"
  message="$3"

  if [ "$expected" != "$actual" ]; then
    printf 'not ok: %s\n' "$message" >&2
    printf '  expected: %s\n' "$expected" >&2
    printf '  actual:   %s\n' "$actual" >&2
    exit 1
  fi
}

assert_empty() {
  actual="$1"
  message="$2"

  if [ -n "$actual" ]; then
    printf 'not ok: %s\n' "$message" >&2
    printf '  actual: %s\n' "$actual" >&2
    exit 1
  fi
}

cd "$tmpdir"

mkdir -p .venv/bin

cat > .venv/bin/activate <<'EOF'
VIRTUAL_ENV="$PWD/.venv"
export VIRTUAL_ENV

deactivate() {
  unset VIRTUAL_ENV
  unset -f deactivate
}
EOF

. "$repo_dir/vv.sh"

vv
assert_eq "$tmpdir/.venv" "${VIRTUAL_ENV:-}" "vv activates .venv"

vv
assert_empty "${VIRTUAL_ENV:-}" "vv deactivates active .venv"

rm -r .venv

if vv 2>/dev/null; then
  printf 'not ok: vv fails when .venv/bin/activate is missing\n' >&2
  exit 1
fi

printf 'ok: vv shell tests passed\n'
