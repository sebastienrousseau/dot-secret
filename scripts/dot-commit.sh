#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0 OR MIT
# Copyright (c) 2026 Sebastien Rousseau
#
# dot-commit.sh               prints the commit of dotfiles whose dot, tools and
#                             workflows this repository is tested and released with
# dot-commit.sh check         fails unless both workflows name that one commit
# dot-commit.sh set <commit>  writes another one
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
flows=(.github/workflows/ci.yml .github/workflows/release.yml)
named="$(sed -nE 's/^ *dot: ([0-9a-f]{40})$/\1/p; s/^ *uses: .*reusable-part-[a-z]+\.yml@([0-9a-f]{40})$/\1/p' "${flows[@]}")"
case "${1:-}" in
  "") sort -u <<<"$named" ;;
  check)
    [[ "$(wc -l <<<"$named")" -eq 4 && "$(sort -u <<<"$named" | wc -l)" -eq 1 ]] || {
      echo "dot-commit.sh: the workflows do not name one commit of dotfiles" >&2
      exit 1
    }
    ;;
  set)
    [[ "${2:-}" =~ ^[0-9a-f]{40}$ ]] || {
      echo "usage: dot-commit.sh set <the whole commit>" >&2
      exit 2
    }
    for flow in "${flows[@]}"; do
      sed -E "s/^( *dot: )[0-9a-f]{40}$/\1$2/; s/^( *uses: .*reusable-part-[a-z]+\.yml@)[0-9a-f]{40}$/\1$2/" "$flow" >"$flow.new"
      mv "$flow.new" "$flow"
    done
    ;;
  *)
    echo "usage: dot-commit.sh [check|set <commit>]" >&2
    exit 2
    ;;
esac
