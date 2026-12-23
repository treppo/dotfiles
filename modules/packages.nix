{ pkgs, ... }:

{
  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    # Core CLI tools
    asciiquarium
    bat
    btop
    curl
    eza
    fd
    ffmpeg
    fortune
    fzf
    gh
    gti
    hurl
    hyperfine
    jujutsu
    jq
    micro
    nms
    nodejs
    ripgrep
    shellcheck
    siege
    tlrc
    tree
    wget
    yq-go
    yt-dlp

    # Custom packages (pkgs/)
    agy
    pi
    omnidiff
    weave
    paclear

    # Cross-platform fonts
    cooper-hewitt
    fira
    fira-code
    fira-mono
    font-bitstream-type1
    inter
    jetbrains-mono
    monaspace
    nerd-fonts.symbols-only
  ];
}
