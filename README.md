# Dotfiles (Nix & Home Manager)

Cross-platform standalone Home Manager configuration for macOS (`aarch64-darwin`) and Fedora Linux (`x86_64-linux`).

## Daily Usage

- Apply configuration changes: `hms`
- Sync/upgrade Homebrew apps (macOS): `brew-sync` (pass `--cleanup` to prune removed entries)
- Bump custom CLI packages (`agy`, `pi`, `omnidiff`, `weave`, `paclear`): `./pkgs/update.sh`
- Update flake inputs (`nixpkgs`, `home-manager`, `nix-flatpak`): `nix flake update`

Private overrides belong in `~/.gitconfig.local` and `~/.ssh/config.local` (never committed to this public repo).

Language runtimes are intentionally not installed globally—add a per-project `flake.nix` and `.envrc` (`use flake`) for `direnv` + `nix-direnv`.

## Fedora Bootstrap

1. Install Determinate Nix and native OS packages:
   ```bash
   curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
   sudo dnf install -y podman tailscale
   flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
   ```
   Install Ghostty and Zed natively on Fedora (COPR/official installer) since they are not managed via Nix or Flatpak.
2. Ensure `~/.ssh/id_ecdsa.pub` exists (used for Git SSH commit/tag signing on Linux). Append its public key to `xdg.configFile."git/allowed_signers"` in `modules/git.nix` so both machines verify commits signed from either workstation.
3. Clone this repo and activate Home Manager:
   ```bash
   git clone git@github.com:treppo/dotfiles.git ~/.config/home-manager
   nix run home-manager -- switch --flake ~/.config/home-manager#treppo@linux
   ```
   Then register and switch to Nix fish as your login shell:
   ```bash
   echo "$HOME/.nix-profile/bin/fish" | sudo tee -a /etc/shells
   chsh -s "$HOME/.nix-profile/bin/fish"
   ```

## macOS Notes

- `modules/homebrew.nix` generates `~/.config/homebrew/Brewfile` and runs `brew bundle --no-upgrade` during `hms` only when the `Brewfile` hash changes.
- **Add an app or font:** add `cask "..."` to `modules/homebrew.nix` and run `hms` (`brew bundle --no-upgrade` installs it automatically when the `Brewfile` hash changes).
- **Remove an app or font:** delete the line from `modules/homebrew.nix`, run `hms`, then run `brew-sync --cleanup`.
- **Upgrade existing Homebrew apps/fonts:** run `brew-sync` (runs `brew bundle` without `--no-upgrade`).
- Ad-hoc installs (`brew install --cask ...`) are left untouched by `hms` until either added to `modules/homebrew.nix` or pruned with `brew-sync --cleanup`.
- Apple fonts (`SF Pro`, `SF Mono`, `New York`), `Charter`, and `Myna` stay in the `Brewfile`.
- `setup/macos.sh` is kept as a manual reference for `defaults` tweaks.
