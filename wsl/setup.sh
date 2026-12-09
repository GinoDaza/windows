#!/usr/bin/env bash
# Sets up WSL Ubuntu from this repo. Safe to re-run (idempotent).
# Usage: bash wsl/setup.sh
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "==> apt packages"
sudo apt update
sudo apt upgrade -y
sudo apt install -y \
  trash-cli tree eza bat htop unzip ffmpeg poppler-utils \
  neovim chafa nodejs npm build-essential \
  openjdk-25-jdk docker.io docker-compose-v2 \
  gh python3.14-venv python3.14-dev

echo "==> cloudflared (Cloudflare apt repo)"
if ! command -v cloudflared >/dev/null 2>&1; then
  sudo mkdir -p --mode=0755 /usr/share/keyrings
  curl -fsSL https://pkg.cloudflare.com/cloudflare-public-v2.gpg | sudo tee /usr/share/keyrings/cloudflare-public-v2.gpg >/dev/null
  echo 'deb [signed-by=/usr/share/keyrings/cloudflare-public-v2.gpg] https://pkg.cloudflare.com/cloudflared any main' | sudo tee /etc/apt/sources.list.d/cloudflared.list >/dev/null
  sudo apt update
  sudo apt install -y cloudflared
fi

echo "==> Rust (rustup)"
if ! command -v rustup >/dev/null 2>&1; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path
fi
. "$HOME/.cargo/env"

echo "==> pnpm"
export PNPM_HOME="$HOME/.local/share/pnpm"
export PATH="$PNPM_HOME:$PATH"
if ! command -v pnpm >/dev/null 2>&1; then
  curl -fsSL https://get.pnpm.io/install.sh | sh -
fi

echo "==> Shell and Neovim config"
mkdir -p "$HOME/.config/nvim"
cp "$REPO/wsl/nvim/init.lua" "$HOME/.config/nvim/init.lua"
cp "$REPO/wsl/bashrc" "$HOME/.bashrc"

echo "==> Claude Code notification hook"
mkdir -p "$HOME/.claude"
cp "$REPO/wsl/claude/notify.sh" "$HOME/.claude/notify.sh"
chmod +x "$HOME/.claude/notify.sh"
python3 - <<'PY'
import json, os
p = os.path.expanduser("~/.claude/settings.json")
cfg = json.load(open(p)) if os.path.exists(p) else {}
cmd = "~/.claude/notify.sh"
stop = cfg.setdefault("hooks", {}).setdefault("Stop", [])
if not any(h.get("command") == cmd for g in stop for h in g.get("hooks", [])):
    stop.append({"hooks": [{"type": "command", "command": cmd}]})
    json.dump(cfg, open(p, "w"), indent=2)
    open(p, "a").write("\n")
PY

echo "==> Windows username (hardcoded into ~/.bashrc)"
WIN_USER="$(cmd.exe /c 'echo %USERNAME%' 2>/dev/null | tr -d '\r\n' || true)"
if [ -z "$WIN_USER" ] || [ ! -d "/mnt/c/Users/$WIN_USER" ]; then
  read -rp "Could not detect Windows user. Enter it: " WIN_USER
fi
sed -i "s|__WIN_USER__|$WIN_USER|" "$HOME/.bashrc"

echo "==> Done. Open a new terminal or run: source ~/.bashrc"
