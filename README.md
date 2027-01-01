# dot-secret

Keep secrets in the keychain or encrypted with age, and issue SSH certificates that end by themselves. It is the part of [`dot`](https://github.com/sebastienrousseau/dotfiles) behind `dot secret`, for macOS and Linux.

## Install

It comes with `dot`. Where `dot` is there without it, this takes the one file that your `dot` names, and checks it first:

```sh
dot cli install secret --yes
```

It needs `dot`: its commands use the library of `dot` to draw, ask and write.

## Commands

| Command | What it does |
| :--- | :--- |
| `dot secret status` | Which provider holds the secrets, and what there is |
| `dot secret init` | Set up the secret provider |
| `dot secret edit` | Edit the encrypted secrets file |
| `dot secret new [<file>]` | Create the secrets file |
| `dot secret list` | Secret names without values |
| `dot secret show <KEY> [--raw]` | One secret |
| `dot secret set <KEY> [<value>]` | Store one secret |
| `dot secret export [<bucket>] [--shell posix\|fish\|nu]` | Print secrets as environment |
| `dot secret check` | Audit secret hygiene |
| `dot secret key list` | SSH keys with their fingerprints, and the age key |
| `dot secret key new [<key> [<file>]]` | Encrypt an SSH key with age |
| `dot secret cert list` | Certificates and expiry |
| `dot secret cert new` | Issue a short-lived SSH certificate |
| `dot secret provider show` | The active provider |
| `dot secret provider set` | Switch provider |
| `dot secret cert remove` | Revoke the current SSH certificate |

`dot help secret` has every option. `dot secret` alone runs `dot secret status`.

## Check a Release

`dot` does this for you. By hand, the first line checks who signed the checksums, the second the archive:

```sh
cosign verify-blob --bundle SHA256SUMS.sigstore.json \
  --certificate-identity-regexp '^https://github\.com/sebastienrousseau/dotfiles/\.github/workflows/reusable-part-release\.yml@' \
  --certificate-github-workflow-repository sebastienrousseau/dot-secret \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com SHA256SUMS
sha256sum -c SHA256SUMS
```

## More

[Development](DEVELOPMENT.md) · [Changes](CHANGELOG.md) · [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) · [Governance](GOVERNANCE.md)

## Licence

Apache-2.0 OR MIT, at your option.
