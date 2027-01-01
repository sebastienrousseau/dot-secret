#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0 OR MIT
# Copyright (c) 2026 Sebastien Rousseau
#
# lint.sh: every script of this repository through shellcheck and shfmt.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
files=()
while IFS= read -r file; do
  head -n 1 "$file" | grep -qE '^#!.*(bash|sh)$' && files+=("$file")
done < <(git ls-files)
shellcheck --severity=error -e SC1091 -e SC2030 -e SC2031 "${files[@]}"
shfmt -i 2 -ci -d "${files[@]}"
echo "lint.sh: ${#files[@]} scripts are clean"
