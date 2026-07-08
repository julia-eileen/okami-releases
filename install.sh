#!/bin/sh
# Okami Forge CLI installer.
#
#   curl -fsSL https://okamiforge.dev/install | sh
#
# Downloads the standalone `okami` binary for your platform from GitHub
# Releases and drops it on your PATH. No Node.js required — the binary
# is self-contained.
#
# Environment overrides:
#   OKAMI_VERSION       Install a specific release tag (default: latest).
#   OKAMI_INSTALL_DIR   Where to place the binary (default: ~/.local/bin).
#   OKAMI_REPO          GitHub owner/repo (default: julia-eileen/okami-forge).
set -eu

# Binaries are published to a PUBLIC releases-only repo (no source) so
# the installer works without auth while the platform repo stays private.
REPO="${OKAMI_REPO:-julia-eileen/okami-releases}"
INSTALL_DIR="${OKAMI_INSTALL_DIR:-$HOME/.local/bin}"

info() { printf '\033[1;36m•\033[0m %s\n' "$1"; }
warn() { printf '\033[1;33m!\033[0m %s\n' "$1" >&2; }
err()  { printf '\033[1;31m✗\033[0m %s\n' "$1" >&2; exit 1; }

# --- Detect platform ---------------------------------------------------------
os=$(uname -s)
case "$os" in
  Linux)  os="linux" ;;
  Darwin) os="darwin" ;;
  *) err "Unsupported OS '$os'. Okami currently ships Linux and macOS binaries." ;;
esac

arch=$(uname -m)
case "$arch" in
  x86_64 | amd64) arch="x64" ;;
  aarch64 | arm64) arch="arm64" ;;
  *) err "Unsupported architecture '$arch'." ;;
esac

asset="okami-${os}-${arch}"

# --- Prerequisites -----------------------------------------------------------
command -v curl >/dev/null 2>&1 || err "curl is required to run this installer."
if ! command -v git >/dev/null 2>&1; then
  warn "git was not found on your PATH. The CLI needs git to commit and push"
  warn "delivered changes — install it before running 'okami serve'."
fi

# --- Resolve version ---------------------------------------------------------
tag="${OKAMI_VERSION:-}"
if [ -z "$tag" ]; then
  info "Resolving latest release…"
  tag=$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest" 2>/dev/null \
    | grep '"tag_name":' | head -1 \
    | sed -E 's/.*"tag_name": *"([^"]+)".*/\1/') || true
  [ -n "$tag" ] || err "Could not determine the latest release. Set OKAMI_VERSION=vX.Y.Z and retry."
fi

url="https://github.com/${REPO}/releases/download/${tag}/${asset}"

# --- Download ----------------------------------------------------------------
info "Downloading okami ${tag} (${os}-${arch})…"
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
if ! curl -fSL --progress-bar -o "$tmp" "$url"; then
  err "Download failed: $url"
fi

# --- Install -----------------------------------------------------------------
mkdir -p "$INSTALL_DIR"
target="${INSTALL_DIR}/okami"
mv "$tmp" "$target"
chmod +x "$target"
trap - EXIT

# --- Verify + PATH guidance --------------------------------------------------
version_out=$("$target" --version 2>/dev/null || echo "")
[ -n "$version_out" ] || err "Installed binary failed to run. Please report this."
info "Installed okami ${version_out} → ${target}"

case ":${PATH}:" in
  *":${INSTALL_DIR}:"*) : ;;
  *)
    warn "${INSTALL_DIR} is not on your PATH. Add this to your shell profile:"
    printf '\n    export PATH="%s:$PATH"\n\n' "$INSTALL_DIR"
    ;;
esac

info "Done. Run 'okami login' to get started."
