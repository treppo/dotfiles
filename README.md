# Dotfiles (chezmoi + mise + Homebrew / Fedora)

Cross-platform dotfiles managed with **chezmoi** and **mise**, using **Homebrew** on macOS and **dnf / Flatpak** scripts on Fedora Linux.

## Daily Usage

- Apply dotfile/template/package changes: `chezmoi apply`
- Edit a managed file: `chezmoi edit ~/.config/fish/config.fish` (or pull back UI edits like Zed with `chezmoi re-add ~/.config/zed/settings.json`)
- Upgrade CLI tools in `mise`: `mise upgrade`
- Add/remove a `mise` tool: edit `dot_config/mise/config.toml.tmpl` via `chezmoi edit ~/.config/mise/config.toml` and run `chezmoi apply` (`mise prune` to remove old ones)
- **macOS Homebrew:**
  - Add an app/font/CLI: add it to `~/.config/homebrew/Brewfile` (`chezmoi edit ~/.config/homebrew/Brewfile`) and run `chezmoi apply` (`brew bundle --no-upgrade` runs automatically when the `Brewfile` changes).
  - Remove one: delete the line from the `Brewfile`, run `chezmoi apply`, then run `brew-sync --cleanup`.
  - Upgrade existing Homebrew apps/fonts: run `brew-sync`.

Private overrides belong in `~/.gitconfig.local` and `~/.ssh/config.local` (never committed to this public repo).

Language runtimes are intentionally not installed globally—`mise` handles per-project versions automatically.

## Fedora Bootstrap

1. Install `chezmoi` and `mise`:
   ```bash
   sudo dnf install -y chezmoi jq
   curl https://mise.run | sh
   ```
2. Apply dotfiles, packages, fonts, and switch login shell:
   ```bash
   chezmoi init --apply git@github.com:treppo/dotfiles.git
   chsh -s /usr/bin/fish
   ```
   If `~/.ssh/id_ecdsa` doesn't exist yet, `chezmoi apply` creates a new ECDSA-384 SSH key automatically, configures it for Git commit/tag signing, and writes `~/.config/git/allowed_signers.local` (including both your macOS Secretive key and this Linux key). Upload `~/.ssh/id_ecdsa.pub` to GitHub as a Signing Key.
   Install Ghostty and Zed natively on Fedora (COPR/official installer).

## macOS Notes

- `run_onchange_after_darwin_install-packages.sh.tmpl` triggers `brew bundle --no-upgrade` only when `dot_config/homebrew/Brewfile` changes.
- `dot_config/fish/plugins/` holds `fzf.fish` and `z` managed by `.chezmoiexternal.toml.tmpl` (no `fisher` needed).
- `setup/macos.sh` is kept as a manual reference for `defaults` tweaks (ignored by `.chezmoiignore`).
