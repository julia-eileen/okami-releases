# Okami Forge — CLI releases

Public distribution point for the [Okami Forge](https://okamiforge.dev) CLI
binaries. The platform source lives in a private repo; this repo holds
only the installer and the compiled binaries so `curl | sh` works without
auth.

## Install

```sh
curl -fsSL https://okamiforge.dev/install | sh
```

Builds are published under [Releases](../../releases) for Linux and macOS
(x64 + arm64), each with a `SHA256SUMS` you can verify against.

## Private beta

Okami Forge is invite-only right now. After installing, run `okami login`
— you'll need an invited account.

**New here? Read the [Quickstart](QUICKSTART.md).**
