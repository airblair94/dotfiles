## hyprland
- hypridle
- hyprpaper
- hypridle
- hyprlock
- hyprlauncher
- hyprpolkit-agent
- xdg-desktop-portal-hyprland
- waybar
- swaync
- kitty

## auth
- gnome-keyring
- 1password
- 1password-cli

## Utility Bar
- waybar
- bluetui
- impala
- ttf-blex-nerd-font-git
- mako

## zsh stuff
- zsh
- zoxide
- fzf
- brightnessctl
- spaceship-prompt
- zsh-autosuggestions
- zsh-syntax-highlighting
- tmux
- tpm (manual git clone)

## helpful apps
- zathura
- zathura-pdf-mupdf

## coding
- nvim
- nvm
- nodejs
- stow

## ai agents (`stow agents` -> ~/.agents)
Shared rules (`~/.agents/AGENTS.md`) and skills (`~/.agents/skills/`) for any AI coding tool.
- Claude Code:
  - `mkdir -p ~/.claude/skills && ln -s ~/.agents/skills/* ~/.claude/skills/`
  - add `@~/.agents/AGENTS.md` to `~/.claude/CLAUDE.md`
- OpenCode: reads `~/.agents/skills` on its own
  - `ln -s ~/.agents/AGENTS.md ~/.config/opencode/AGENTS.md`
