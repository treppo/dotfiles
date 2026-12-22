{ ... }:

{
  imports = [
    ../modules/packages.nix
    ../modules/direnv.nix
    ../modules/fish.nix
    ../modules/git.nix
    ../modules/ssh.nix
    ../modules/ghostty.nix
    ../modules/helix.nix
    ../modules/zed.nix
    ../modules/flatpak.nix
  ];

  home = {
    username = "treppo";
    homeDirectory = "/home/treppo";
    stateVersion = "25.11";
  };

  programs.home-manager.enable = true;

  programs.git.settings.user.signingkey = "~/.ssh/id_ecdsa.pub";
}
