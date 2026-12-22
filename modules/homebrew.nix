{ config, lib, ... }:

let
  brewfilePath = "${config.xdg.configHome}/homebrew/Brewfile";
  hashStateFile = "${config.xdg.stateHome}/home-manager/brewfile.sha256";
  brewBin = "/opt/homebrew/bin/brew";
in
{
  xdg.configFile."homebrew/Brewfile".text = ''
    # Native daemon-backed tools (not managed by Nix)
    brew "podman"
    brew "tailscale"

    # GUI applications
    cask "appcleaner"
    cask "billy"
    cask "bitwarden"
    cask "blackhole-2ch"
    cask "excalidrawz"
    cask "firefox"
    cask "ghostty"
    cask "grandperspective"
    cask "handbrake-app"
    cask "helium-browser"
    cask "iina"
    cask "imageoptim"
    cask "intellij-idea"
    cask "libreoffice"
    cask "losslesscut"
    cask "microsoft-edge"
    cask "muesli"
    cask "nordvpn"
    cask "obs"
    cask "obsidian"
    cask "podman-desktop"
    cask "quicklook-video"
    cask "raycast"
    cask "secretive"
    cask "signal"
    cask "slack"
    cask "stremio"
    cask "sublime-text"
    cask "the-unarchiver"
    cask "vlc"
    cask "vscodium"
    cask "waterfox"
    cask "zed"
    cask "zoom"

    # Fonts not available in nixpkgs
    cask "font-charter"
    cask "font-myna"
    cask "font-new-york"
    cask "font-sf-mono"
    cask "font-sf-pro"
  '';

  home.activation.brewBundle = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    if [ -x "${brewBin}" ] && [ -f "${brewfilePath}" ]; then
      CURRENT_HASH="$(/usr/bin/shasum -a 256 "${brewfilePath}" | /usr/bin/awk '{print $1}')"
      STORED_HASH=""
      if [ -f "${hashStateFile}" ]; then
        STORED_HASH="$(/bin/cat "${hashStateFile}")"
      fi
      if [ "$CURRENT_HASH" != "$STORED_HASH" ]; then
        noteEcho "Brewfile changed; running brew bundle --no-upgrade..."
        run /bin/mkdir -p "$(/usr/bin/dirname "${hashStateFile}")"
        run "${brewBin}" bundle --file="${brewfilePath}" --no-upgrade
        if [ -z "''${DRY_RUN:-}" ]; then
          printf '%s\n' "$CURRENT_HASH" > "${hashStateFile}"
        fi
      else
        verboseEcho "Brewfile unchanged; skipping brew bundle."
      fi
    fi
  '';

  programs.fish.functions.brew-sync = {
    description = "Sync Homebrew packages from the managed Brewfile";
    body = ''${brewBin} bundle --file="${brewfilePath}" $argv'';
  };
}
