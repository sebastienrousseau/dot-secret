<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->
<!-- Copyright (c) 2026 Sebastien Rousseau -->

# Rules for Changes

For people and for AI agents.

1. **The interface is a promise.** people and scripts call `dot secret` by the words in `plugins/secret/dot-plugin.toml`. A word keeps its meaning; an old one is listed with the release that ends it.
2. **One version for the family.** Do not raise or tag it here alone.
3. **Own folder only.** A script loads files of this part and of the library of `dot` (`$DOT_SDK`). It reaches another part by command, never by file. It runs with bash 3.2.
4. **Limits.** At most 60 lines, cyclomatic 10 and cognitive 15 for a function, 500 lines for a file.
5. **A test runs the code** and was seen failing without the change. Never lower a limit or skip a test to get a green check.
6. **Commits** are signed and conventional. `Signed-off-by` is a person's; an agent says its part with `Assisted-by`.
7. **No release, tag or merge** without the owner.
