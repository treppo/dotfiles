# Dotfiles (chezmoi + mise + Homebrew / Fedora)

Cross-platform dotfiles managed with **chezmoi** and **mise**, using **Homebrew** on macOS and **dnf / Flatpak** scripts on Fedora Linux.

## Daily Usage

- Apply dotfile/template/package changes: `chezmoi apply`
- Edit a managed file: `chezmoi edit ~/.config/fish/config.fish` (or pull back UI edits like Zed with `chezmoi re-add ~/.config/zed/settings.json`)
- Commit and push dotfiles: `chezmoi cd && git add -A && git commit -m "Describe change" && git push`

### `mise` tools (macOS & Fedora)

- **Install via chezmoi:**
  ```sh
  chezmoi edit ~/.config/mise/config.toml   # add e.g. ripgrep = "latest"
  chezmoi apply                             # runs `mise install --yes` automatically
  ```
- **Install via `mise` directly, then sync back:**
  ```sh
  mise use -g <tool>@latest
  chezmoi re-add ~/.config/mise/config.toml
  ```
- **Remove a tool:**
  - Via chezmoi: delete the line with `chezmoi edit ~/.config/mise/config.toml`, run `chezmoi apply`, then `mise prune`.
  - Via `mise` directly: run `mise unuse -g <tool>` and `chezmoi re-add ~/.config/mise/config.toml` (then `mise prune` to delete old files).
- **Upgrade:**
  ```sh
  mise upgrade          # all tools
  mise upgrade <tool>   # single tool
  ```

### Homebrew apps, fonts & CLIs (macOS only)

- **Install via chezmoi:**
  ```sh
  chezmoi edit ~/.config/homebrew/Brewfile  # add `brew "..."` or `cask "..."`
  chezmoi apply                             # runs `brew bundle --no-upgrade` automatically
  ```
- **Install via `brew` directly, then sync back:**
  ```sh
  brew install <formula>                    # or: brew install --cask <cask>
  chezmoi edit ~/.config/homebrew/Brewfile  # add the matching line
  ```
  Or overwrite the `Brewfile` with everything currently installed (note: `dump` removes comments and grouping):
  ```sh
  brew bundle dump --force --file=~/.config/homebrew/Brewfile
  chezmoi re-add ~/.config/homebrew/Brewfile
  ```
- **Remove a package:**
  - Via chezmoi: delete the line with `chezmoi edit ~/.config/homebrew/Brewfile`, run `chezmoi apply`, then `brew-sync --cleanup`.
  - Via `brew` directly: run `brew uninstall <formula>` (or `--cask <cask>`), then delete the line from `Brewfile` (or run `brew bundle dump --force --file=~/.config/homebrew/Brewfile && chezmoi re-add ~/.config/homebrew/Brewfile`).
- **Upgrade:**
  ```sh
  brew-sync                     # upgrade everything in Brewfile
  brew upgrade <formula>        # or: brew upgrade --cask <cask>
  ```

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
