#!/bin/bash
# Sync the Xe, antex and ventox project pages into public/.
#
#   ./scripts/sync-project-pages.sh                 # build and sync all
#   ./scripts/sync-project-pages.sh --no-build      # copy the existing builds
#   ./scripts/sync-project-pages.sh xe antex        # only these
#
# Source repos default to ~/Projects/{Xe,antex,ventox}; override with
# XE_DIR, ANTEX_DIR or VENTOX_DIR.
#
# Xe lives on the site/landing branch, so the script reads it with
# `git show site/landing:site/index.html` and does not care which branch
# the Xe working tree is on.
#
# The same script runs in .github/workflows/sync-project-pages.yml when a
# project repository dispatches the sync-project-pages event. When run locally,
# review `git status --short public/`, then commit and push.
set -euo pipefail

ROOT=$(git rev-parse --show-toplevel)
XE_DIR=${XE_DIR:-$HOME/Projects/Xe}
ANTEX_DIR=${ANTEX_DIR:-$HOME/Projects/antex}
VENTOX_DIR=${VENTOX_DIR:-$HOME/Projects/ventox}
BUILD=1
PAGES=()

usage() {
  cat <<'EOF'
Usage: scripts/sync-project-pages.sh [--no-build] [page...]

Pages: xe, antex, ventox. With no page arguments, syncs all three.
  --no-build   copy the existing website/build directories instead of rebuilding
  -h, --help   show this help

Source overrides: XE_DIR, ANTEX_DIR, VENTOX_DIR.
EOF
}

say() { printf '%s\n' "$*"; }
die() { printf 'sync-project-pages: %s\n' "$*" >&2; exit 1; }

for arg in "$@"; do
  case $arg in
  --no-build) BUILD=0 ;;
  -h | --help) usage; exit 0 ;;
  xe | antex | ventox) PAGES+=("$arg") ;;
  *) printf 'unknown argument: %s\n' "$arg" >&2; usage >&2; exit 2 ;;
  esac
done

if (( ${#PAGES[@]} == 0 )); then
  PAGES=(xe antex ventox)
fi

clean_target() {
  local target=$1
  case $target in
  "$ROOT"/public/xe | "$ROOT"/public/antex | "$ROOT"/public/ventox) ;;
  *) die "refusing to remove $target" ;;
  esac
  rm -rf -- "$target"
}

# Rebuild into website/build. If the build fails after its own `rm -rf build`,
# restore the previous build so --no-build fallback and the next run still work.
build_with_backup() {
  local dir=$1
  local build=$dir/website/build
  local backup
  backup=$(mktemp -d)
  if [[ -d $build ]]; then
    cp -a "$build/." "$backup/"
  fi
  if (cd "$dir" && ./website/build.sh); then
    rm -rf -- "$backup"
    return 0
  fi
  say "   build failed; restoring the previous website/build"
  rm -rf -- "$build"
  mkdir -p "$build"
  cp -a "$backup/." "$build/"
  rm -rf -- "$backup"
  return 1
}

sync_xe() {
  say '== xe'
  local tmp
  tmp=$(mktemp)
  if ! git -C "$XE_DIR" show site/landing:site/index.html > "$tmp" 2>/dev/null; then
    if ! git -C "$XE_DIR" show origin/site/landing:site/index.html > "$tmp" 2>/dev/null; then
      rm -f -- "$tmp"
      die "cannot read site/index.html from $XE_DIR (site/landing)"
    fi
  fi
  python3 - "$tmp" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
text = path.read_text()
marker = '<!doctype html>\n'
source = '<!-- Source: https://github.com/jianlongliu/Xe/blob/site/landing/site/index.html -->\n'
if 'Source: https://github.com/jianlongliu/Xe/blob/site/landing/site/index.html' not in text:
    text = text.replace(marker, marker + source, 1)
path.write_text(text)
PY
  clean_target "$ROOT/public/xe"
  mkdir -p "$ROOT/public/xe"
  install -m 0644 "$tmp" "$ROOT/public/xe/index.html"
  rm -f -- "$tmp"
  say '   public/xe/index.html'
}

sync_antex() {
  say '== antex'
  if ((BUILD)); then
    if [[ -f $ANTEX_DIR/website/docs/book.toml ]] && ! command -v mdbook >/dev/null 2>&1; then
      die "mdbook is required to build $ANTEX_DIR/website; install it or pass --no-build"
    fi
    build_with_backup "$ANTEX_DIR" ||
      die "build failed in $ANTEX_DIR/website; refusing to sync a stale build"
  fi
  [[ -f $ANTEX_DIR/website/build/index.html ]] || die "missing $ANTEX_DIR/website/build/index.html"
  clean_target "$ROOT/public/antex"
  mkdir -p "$ROOT/public/antex"
  cp -a "$ANTEX_DIR/website/build/." "$ROOT/public/antex/"
  say '   public/antex/'
}

sync_ventox() {
  say '== ventox'
  if ((BUILD)); then
    build_with_backup "$VENTOX_DIR" ||
      die "build failed in $VENTOX_DIR/website; refusing to sync a stale build"
  fi
  [[ -f $VENTOX_DIR/website/build/index.html ]] || die "missing $VENTOX_DIR/website/build/index.html"
  clean_target "$ROOT/public/ventox"
  mkdir -p "$ROOT/public/ventox"
  cp -a "$VENTOX_DIR/website/build/." "$ROOT/public/ventox/"
  sed -i.bak 's|https://jianlongliu.github.io/vento/|https://jianl.dev/ventox/|g' \
    "$ROOT/public/ventox/index.html" "$ROOT/public/ventox/zh.html"
  rm -f "$ROOT/public/ventox/index.html.bak" "$ROOT/public/ventox/zh.html.bak"
  say '   public/ventox/ (canonical -> https://jianl.dev/ventox/)'
}

for page in "${PAGES[@]}"; do
  "sync_$page"
done

say
say 'Synced. Review the diff before committing:'
say '  git status --short public/'
