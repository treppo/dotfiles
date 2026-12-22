{ ... }:

let
  secretiveSocket = "/Users/treppo/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh";
  secretiveKey = "/Users/treppo/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/PublicKeys/9edac144429989acae738d1eb99ddfba.pub";
in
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
    ../modules/homebrew.nix
  ];

  home = {
    username = "treppo";
    homeDirectory = "/Users/treppo";
    stateVersion = "25.11";

    sessionVariables = {
      SSH_AUTH_SOCK = secretiveSocket;
    };
  };

  programs.home-manager.enable = true;

  programs.fish.shellInit = ''
    fish_add_path --path --append /opt/homebrew/bin /opt/homebrew/sbin "/Applications/IntelliJ IDEA.app/Contents/MacOS"
  '';

  programs.git.settings = {
    credential.helper = "osxkeychain";
    user.signingkey = secretiveKey;
  };

  programs.ssh.settings."*" = {
    IdentityAgent = secretiveSocket;
  };
}
