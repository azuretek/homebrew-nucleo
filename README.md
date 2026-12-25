# homebrew-nucleo

Homebrew formulas for [nucleoctl](https://github.com/azuretek/nucleoctl), which installs, updates, backs up and rolls back a [Núcleo](https://nucleo.azuretek.com) gateway.

## Install

Every nucleoctl release so far is a dev build, so install from the dev channel:

```
brew install azuretek/nucleo/nucleoctl-dev
```

From the first stable release, the stable channel is:

```
brew install azuretek/nucleo/nucleoctl
```

The two install the same `nucleoctl` command and conflict, so a machine follows one. To switch, uninstall one and install the other.

`brew upgrade` moves nucleoctl to the newest release on its channel. A nucleoctl installed this way leaves updates to Homebrew: `nucleoctl self-update` refuses and names the `brew upgrade` to run.

## How the formulas are kept

nucleoctl's release job writes the formula for each release from that release's `SHA256SUMS`, checks it with `brew style`, installs it and runs its test, then pushes it here: `nucleoctl-dev` on every dev release, `nucleoctl` on every stable one. Each publish is tagged with the release it carries, for example `v0.1.0-dev.51`, annotated with the formula, its version and the run that published it; a tag is never moved. A change made here by hand is overwritten by the next release, so change `ci/homebrew-formula.sh` in azuretek/nucleoctl instead.

Linux and macOS, on x86_64 and arm64, use the same release binaries that `nucleoctl self-update` and the install script use.
