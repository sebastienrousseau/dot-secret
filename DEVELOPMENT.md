<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->
<!-- Copyright (c) 2026 Sebastien Rousseau -->

# Development

This repository holds the part as it is in a tree of `dot`: `plugins/secret/`, and the tests that name no other part. Tests of several parts together are in [dotfiles](https://github.com/sebastienrousseau/dotfiles). You need bash, git, GNU tar, `shellcheck` and `shfmt`.

A test needs a `dot` around it. Take the commit that `scripts/dot-commit.sh` prints:

```sh
git clone https://github.com/sebastienrousseau/dotfiles ../dot && git -C ../dot checkout "$(scripts/dot-commit.sh)"
```

## Each Check in CI, and How to Run It Here

| Check | Command |
| :--- | :--- |
| Scripts | `scripts/lint.sh` |
| The version has its changes | `scripts/version.sh check` |
| The part packs | `bash ../dot/tools/release/pack-part.sh secret --from . --output dist` |
| It works in a `dot` without it, and its tests pass | `bash ../dot/tools/release/try-part.sh secret dist/*.tar.gz --tests . --dot ../dot` |

To test against another commit of `dot`: `scripts/dot-commit.sh set <commit>`.

## A Release

The owner releases the family together. A signed tag `vX.Y.Z` starts `release.yml`, which leaves a signed draft.
