#!/bin/bash
# ══════════════════════════════════════════════════════════════
#  macOS Terminal Setup — Catppuccin Mocha + Starship (2026)
#  รันด้วย:  bash ~/setup_terminal_install.sh
# ══════════════════════════════════════════════════════════════

set -e

echo "▶ ขั้นที่ 1/6 — ตรวจสอบ Homebrew..."
if ! command -v brew &>/dev/null; then
  echo "  ติดตั้ง Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "  Homebrew มีอยู่แล้ว ✓"
fi

if [[ -f /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

echo ""
echo "▶ ขั้นที่ 2/6 — ติดตั้ง Tools..."
brew install starship eza bat fzf zoxide zsh-autosuggestions zsh-syntax-highlighting
brew install --cask font-jetbrains-mono-nerd-font
echo "  ติดตั้ง Tools เสร็จ ✓"

echo ""
echo "▶ ขั้นที่ 3/6 — สร้าง Catppuccin Mocha Terminal Profile..."
cat > /tmp/setup_catppuccin.swift << 'SWIFT'
#!/usr/bin/swift
import Cocoa

func color(r: Int, g: Int, b: Int, a: CGFloat = 1.0) -> Data {
    let c = NSColor(red: CGFloat(r)/255, green: CGFloat(g)/255, blue: CGFloat(b)/255, alpha: a)
    return try! NSKeyedArchiver.archivedData(withRootObject: c, requiringSecureCoding: false)
}

var profile: [String: Any] = [
    "name": "Catppuccin Mocha", "type": "Window Settings", "ProfileCurrentVersion": 2.07,
    "BackgroundColor":  color(r:30,  g:30,  b:46),
    "TextColor":        color(r:205, g:214, b:244),
    "BoldTextColor":    color(r:205, g:214, b:244),
    "CursorColor":      color(r:243, g:139, b:168),
    "SelectionColor":   color(r:88,  g:91,  b:112, a:0.7),
    "ANSIBlackColor":         color(r:69,  g:71,  b:90),
    "ANSIRedColor":           color(r:243, g:139, b:168),
    "ANSIGreenColor":         color(r:166, g:227, b:161),
    "ANSIYellowColor":        color(r:249, g:226, b:175),
    "ANSIBlueColor":          color(r:137, g:180, b:250),
    "ANSIMagentaColor":       color(r:203, g:166, b:247),
    "ANSICyanColor":          color(r:137, g:220, b:235),
    "ANSIWhiteColor":         color(r:186, g:194, b:222),
    "ANSIBrightBlackColor":   color(r:88,  g:91,  b:112),
    "ANSIBrightRedColor":     color(r:243, g:139, b:168),
    "ANSIBrightGreenColor":   color(r:166, g:227, b:161),
    "ANSIBrightYellowColor":  color(r:249, g:226, b:175),
    "ANSIBrightBlueColor":    color(r:137, g:180, b:250),
    "ANSIBrightMagentaColor": color(r:203, g:166, b:247),
    "ANSIBrightCyanColor":    color(r:137, g:220, b:235),
    "ANSIBrightWhiteColor":   color(r:205, g:214, b:244),
    "columnCount": 220, "rowCount": 50, "WindowAlpha": 0.97,
    "useOptionAsMetaKey": true,
]
if let font = NSFont(name: "JetBrainsMonoNFM-Regular", size: 14) {
    profile["Font"] = try! NSKeyedArchiver.archivedData(withRootObject: font, requiringSecureCoding: false)
}
let out = NSHomeDirectory() + "/CatppuccinMocha.terminal"
let data = try! PropertyListSerialization.data(fromPropertyList: profile, format: .xml, options: 0)
try! data.write(to: URL(fileURLWithPath: out))
print("  สร้างสำเร็จ: \(out) ✓")
SWIFT
swift /tmp/setup_catppuccin.swift

echo ""
echo "▶ ขั้นที่ 4/6 — สร้าง Starship Config (Catppuccin Mocha)..."
mkdir -p ~/.config
cat > ~/.config/starship.toml << 'TOML'
palette = "catppuccin_mocha"

format = """
$directory$git_branch$git_status$python$nodejs$rust$golang
$character"""

[directory]
style = "bold blue"
truncation_length = 4
truncate_to_repo = true

[git_branch]
format = " on [$symbol$branch]($style) "
symbol = " "
style = "bold mauve"

[git_status]
format = '([$all_status$ahead_behind]($style) )'
style = "bold peach"

[character]
success_symbol = "[❯](bold green)"
error_symbol = "[❯](bold red)"

[python]
format = "via [🐍 $version]($style) "
style = "bold yellow"

[nodejs]
format = "via [ $version]($style) "
style = "bold green"

[palettes.catppuccin_mocha]
rosewater = "#f5e0dc"
flamingo  = "#f2cdcd"
pink      = "#f5c2e7"
mauve     = "#cba6f7"
red       = "#f38ba8"
maroon    = "#eba0ac"
peach     = "#fab387"
yellow    = "#f9e2af"
green     = "#a6e3a1"
teal      = "#94e2d5"
sky       = "#89dceb"
sapphire  = "#74c7ec"
blue      = "#89b4fa"
lavender  = "#b4befe"
text      = "#cdd6f4"
subtext1  = "#bac2de"
subtext0  = "#a6adc8"
overlay2  = "#9399b2"
overlay1  = "#7f849c"
overlay0  = "#6c7086"
surface2  = "#585b70"
surface1  = "#45475a"
surface0  = "#313244"
base      = "#1e1e2e"
mantle    = "#181825"
crust     = "#11111b"
TOML
echo "  Starship config เสร็จ ✓"

echo ""
echo "▶ ขั้นที่ 5/6 — อัปเดต ~/.zshrc..."
if ! grep -q "Catppuccin Mocha + Starship" ~/.zshrc 2>/dev/null; then
cat >> ~/.zshrc << 'ZSHRC'

# ─── Terminal Setup: Catppuccin Mocha + Starship ────────────────────

# Locale & Thai Support
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY HIST_VERIFY

# Completion
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Plugins
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Tools
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
source <(fzf --zsh)

# Aliases
alias ls='eza --icons --group-directories-first'
alias ll='eza -lhF --icons --group-directories-first --git'
alias la='eza -lahF --icons --group-directories-first --git'
alias lt='eza --tree --icons --level=2'
alias cat='bat --style=plain'
alias z='zoxide'
alias ..='cd ..'
alias ...='cd ../..'
alias cls='clear'
# ────────────────────────────────────────────────────────────────────
ZSHRC
  echo "  อัปเดต ~/.zshrc เสร็จ ✓"
else
  echo "  ~/.zshrc มี config อยู่แล้ว (ข้าม) ✓"
fi

echo ""
echo "▶ ขั้นที่ 6/6 — รีโหลด Shell..."
source ~/.zshrc 2>/dev/null || true
echo "  รีโหลดเสร็จ ✓"

echo ""
echo "══════════════════════════════════════════════════════"
echo "  ติดตั้งเสร็จสมบูรณ์!"
echo ""
echo "  สิ่งที่ต้องทำด้วยมือ 1 ครั้ง:"
echo "  1. ดับเบิลคลิก ~/CatppuccinMocha.terminal"
echo "  2. Terminal → Settings → Profiles"
echo "  3. เลือก 'Catppuccin Mocha' → คลิก 'Default'"
echo "  4. เปิด Terminal หน้าต่างใหม่ เพื่อดูผล"
echo "══════════════════════════════════════════════════════"
