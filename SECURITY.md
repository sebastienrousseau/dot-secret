<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->
<!-- Copyright (c) 2026 Sebastien Rousseau -->

# Security Policy

## Reporting a Vulnerability

Please report it [privately on GitHub](https://github.com/sebastienrousseau/dot-secret/security/advisories/new), not in a public issue. Say which version (`dot secret --version`), which system, and how to make it happen. You get an answer within 14 days. A repair ships with the next release of the family, or sooner when it is serious.

## Supported Versions

The latest release.

## What It May Do

- On macOS a secret is in the keychain; elsewhere it is a file encrypted with age, in a folder that only its owner can read.
- `dot secret list` shows names and no value. `dot secret show` and `dot secret export` print values: that is what they are for.

## Checking a Release

[README.md](README.md#check-a-release) has the commands.
