# Design: Cross-Platform Nix & Home Manager Migration

## 1. Intent & Why

Replace three separate, OS-divergent mechanisms—a `~`-rooted git dotfiles repo (`treppo/dotfiles`), Homebrew CLI formulas, and `mise`—with a single Nix flake + standalone Home Manager configuration shared between:

- **macOS workstation:** Apple Silicon (`aarch64-darwin`, user `treppo`, home `/Users/treppo`)
- **Linux workstation:** Fedora GUI desktop (`x86_64-linux`, user `treppo`, home `/home/treppo`)

The goal is one declarative CLI, shell, editor, and font environment across both machines, with strictly per-project language runtimes via `direnv` + `nix-direnv`, native OS-integrated daemons (`podman`, `tailscale`, built-in `openssh`), and declarative native GUI apps per OS (`Brewfile` on macOS, `nix-flatpak` on Fedora).

## 2. Goals, Non-Goals & Anti-Goals

### Goals
- Single shared Nix flake (`treppo/dotfiles`) driving standalone Home Manager on both `aarch64-darwin` and `x86_64-linux`.
- Nix-only for all shared CLI tools (eliminating `mise` and all non-daemon Homebrew CLI formulas/taps).
- Language runtimes strictly per-project via `direnv` + `nix-direnv` (no global `node`, `java`, `rust`, `yarn`, `clojure`, `babashka`, or `graalvm`).
- OS-native handling for daemon-backed tools (`podman`, `tailscale`, built-in `openssh`) and GUI apps (`Brewfile` on macOS, `nix-flatpak` on Fedora).
- Shared configs for Fish, Ghostty (+ shaders), Helix (+ theme), Zed, Git, SSH, and fonts, with OS conditionals for macOS Secretive vs. Linux `~/.ssh/id_ecdsa.pub`.
- Safe, public-repo-friendly structure and reversible cutover off `~/.git`, Homebrew CLI formulas, and `mise`.

### Non-Goals
- Managing macOS `defaults` (`setup/macos.sh`) or Fedora `dnf` packages declaratively via Nix.
- Packaging GUI apps via Nix or `nixGL`.
- Adding `flake.nix` files to existing project repos during this migration (only enabling global `direnv` + `nix-direnv`).

### Anti-Goals
- Slow routine `home-manager switch` runs caused by unconditional `brew bundle` or Flatpak network updates.
- Read-only Nix symlinks breaking Zed's UI settings edits.
- Destructive pruning of ad-hoc casks or Fedora system Flatpaks on activation.
- Leaking private hosts/credentials into the public `treppo/dotfiles` repo, or losing uncommitted local edits during cutover.

## 3. Approaches Considered

1. **System Architecture — Standalone Home Manager on both OSes + `Brewfile` hook** (over `nix-darwin` + Home Manager on macOS): identical workflow on both machines, no `nix-darwin`, no `sudo` for routine switches.
2. **Cross-Platform GUI Apps — Declarative native per-OS (`Brewfile` on macOS + `nix-flatpak` on Fedora)** (over Nix GUI packages / `nixGL`): native binaries with full OS integration on both platforms while declaring app lists inside the same flake and sharing all configs.
