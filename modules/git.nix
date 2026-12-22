{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;

    ignores = [
      "*.iml"
      "**/.claude/settings.local.json"
    ];

    includes = [
      { path = "~/.gitconfig.local"; }
    ];

    settings = {
      color = {
        ui = true;
        branch = {
          current = "yellow reverse";
          local = "yellow";
          remote = "green";
        };
        diff = {
          meta = "yellow bold";
          frag = "magenta bold";
          old = "red";
          new = "green";
        };
      };

      alias = {
        l = "log --graph --format=format:'%C(blue)%h%C(reset) %C(green)(%ar)%C(reset) %C(black)%s%C(reset) %C(magenta)[%an]%C(reset)%C(yellow)%d%C(reset)'";
        identity = ''! git config user.name "$(git config user.$1.name)"; git config user.email "$(git config user.$1.email)"; git config user.signingkey "$(git config user.$1.signingkey)"; :'';
      };

      format.pretty = "format:%C(blue)%ad%Creset %C(yellow)%h%C(green)%d%Creset %C(blue)%s %C(magenta) [%an]%Creset";

      core = {
        editor = "hx";
        autocrlf = "input";
      };

      rerere.enabled = true;

      merge = {
        ff = "only";
        conflictstyle = "diff3";
      };

      commit.gpgSign = true;

      push = {
        default = "current";
        followTags = true;
      };

      pull.ff = "only";

      status.showUntrackedFiles = "all";

      pager.difftool = true;

      tag.forceSignAnnotated = true;

      user = {
        useConfigOnly = true;
        name = "Christian Treppo";
        email = "christian@treppo.org";
      };

      init.defaultBranch = "main";

      gpg = {
        format = "ssh";
        ssh.allowedSignersFile = "${config.xdg.configHome}/git/allowed_signers";
      };

      diff = {
        external = "${pkgs.omnidiff}/bin/omnidiff";
        tool = "omnidiff";
      };

      difftool = {
        prompt = false;
        omnidiff.cmd = ''${pkgs.omnidiff}/bin/omnidiff "$LOCAL" "$REMOTE"'';
      };
    };
  };

  xdg.configFile."git/allowed_signers".text = ''
    christian@treppo.org namespaces="git" ecdsa-sha2-nistp384 AAAAE2VjZHNhLXNoYTItbmlzdHAzODQAAAAIbmlzdHAzODQAAABhBAv7hteZj7i+gGftjZcPNX5nODIUEQFUuJDneyEp4KV92X+P74TDZOBPoBr6SQ8mPW+g5HkEyURg921tm1AXr5sSiLq1k7Ljh0OiqsDJhNziC0UKRxBff5QXMR+rVsZWxw==
  '';
}
