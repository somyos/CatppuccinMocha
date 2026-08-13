#!/bin/bash
# ══════════════════════════════════════════════════════════════
#  macOS Terminal Uninstall — Catppuccin Mocha + Starship
#  รันด้วย:  bash ~/setup_terminal_uninstall.sh
# ══════════════════════════════════════════════════════════════

set -e

if [[ -f /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

echo "▶ ขั้นที่ 1/4 — ถอนการติดตั้ง Tools..."
brew uninstall --ignore-dependencies starship eza bat fzf zoxide zsh-autosuggestions zsh-syntax-highlighting 2>/dev/null || true
brew uninstall --cask font-jetbrains-mono-nerd-font 2>/dev/null || true
echo "  ถอนการติดตั้ง Tools เสร็จ ✓"

echo ""
echo "▶ ขั้นที่ 2/4 — ลบ Config Files..."
rm -f ~/.config/starship.toml
rm -f ~/CatppuccinMocha.terminal
echo "  ลบ config files เสร็จ ✓"

echo ""
echo "▶ ขั้นที่ 3/4 — คืนค่า ~/.zshrc..."
if [[ -f ~/.zshrc ]]; then
  # ลบ block ที่เพิ่มโดย install script
  sed -i '' '/# ─── Terminal Setup: Catppuccin Mocha + Starship/,/# ──────────────────────────────────────────────────────────────────────/d' ~/.zshrc
  echo "  คืนค่า ~/.zshrc เสร็จ ✓"
else
  echo "  ไม่พบ ~/.zshrc (ข้าม)"
fi

echo ""
echo "▶ ขั้นที่ 4/4 — รีโหลด Shell..."
source ~/.zshrc 2>/dev/null || true
echo "  รีโหลดเสร็จ ✓"

echo ""
echo "══════════════════════════════════════════════════════"
echo "  ถอนการติดตั้งเสร็จสมบูรณ์!"
echo ""
echo "  สิ่งที่ต้องทำด้วยมือ (ถ้าต้องการ):"
echo "  1. Terminal → Settings → Profiles"
echo "  2. ลบ profile 'Catppuccin Mocha' ออก"
echo "  3. เลือก profile อื่นเป็น Default"
echo "══════════════════════════════════════════════════════"
