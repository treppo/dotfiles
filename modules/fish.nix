{ lib, pkgs, ... }:

{
  home.sessionVariables = {
    LC_ALL = "en_US.UTF-8";
    EDITOR = "hx";
  };

  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.fish = {
    enable = true;

    shellInit = lib.mkBefore ''
      fish_add_path --path --prepend --move /nix/var/nix/profiles/default/bin
      fish_add_path --path --prepend --move "$HOME/.nix-profile/bin"
    '';

    plugins = [
      {
        name = "fzf-fish";
        src = pkgs.fishPlugins.fzf-fish.src;
      }
      {
        name = "z";
        src = pkgs.fishPlugins.z.src;
      }
    ];

    functions = {
      fish_prompt = {
        description = "Write out the prompt";
        body = ''
          set -l last_status $status

          if test $last_status -ne 0
              printf "%s(%d)%s " (set_color red --bold) $last_status (set_color normal)
          end

          set -l color_cwd
          set -l suffix
          switch "$USER"
              case root toor
                  if set -q fish_color_cwd_root
                      set color_cwd $fish_color_cwd_root
                  else
                      set color_cwd $fish_color_cwd
                  end
                  set suffix '#'
              case '*'
                  set color_cwd $fish_color_cwd
                  set suffix '>'
          end

          echo -n -s "$USER" ' ' (set_color $color_cwd) (prompt_pwd) (set_color normal) "$suffix "
        '';
      };

      hms = {
        description = "Switch Home Manager configuration for the current OS";
        body = ''
          switch (uname -s)
              case Darwin
                  home-manager switch --flake ~/.config/home-manager#treppo@macos $argv
              case Linux
                  home-manager switch --flake ~/.config/home-manager#treppo@linux $argv
              case '*'
                  echo "Unsupported OS: "(uname -s) >&2
                  return 1
          end
        '';
      };

      __fuzzy_find = {
        wraps = "fzf";
        description = "alias __fuzzy_find=fzf";
        body = "fzf $argv";
      };

      dotenv = "export (grep '^[^#]' $argv | xargs -L 1)";

      g = {
        wraps = "git";
        description = "alias g=git";
        body = "git $argv";
      };
      ga = "git add -A $argv";
      gam = {
        wraps = "git commit --amend";
        description = "alias gam=git commit --amend";
        body = "git commit --amend $argv";
      };
      gb = {
        wraps = "git branch";
        description = "alias gb=git branch";
        body = "git branch $argv";
      };
      gc = "git commit $argv";
      gcm = {
        wraps = "git commit --message";
        description = "alias gcm=git commit --message";
        body = "git commit --message $argv";
      };
      gco = {
        wraps = "git checkout";
        description = "alias gco=git checkout";
        body = "git checkout $argv";
      };
      gcp = {
        wraps = "git cherry-pick";
        description = "alias gcp=git cherry-pick";
        body = "git cherry-pick $argv";
      };
      gcpa = {
        wraps = "git cherry-pick --abort";
        description = "alias gcpa git cherry-pick --abort";
        body = "git cherry-pick --abort $argv";
      };
      gcpc = {
        wraps = "git cherry-pick --continue";
        description = "alias gcpc git cherry-pick --continue";
        body = "git cherry-pick --continue $argv";
      };
      gd = "git diff $argv";
      gf = "git fetch $argv";
      gfr = {
        wraps = "git fetch && git rebase";
        description = "alias gfr git fetch && git rebase";
        body = "git fetch && git rebase $argv";
      };
      ghs = {
        wraps = "gh stack";
        description = "alias ghs gh stack";
        body = "gh stack $argv";
      };
      ghsm = {
        wraps = "gh stack modify";
        description = "alias ghsm gh stack modify";
        body = "gh stack modify $argv";
      };
      ghsp = {
        wraps = "gh stack push";
        description = "alias ghsp gh stack push";
        body = "gh stack push $argv";
      };
      ghsr = {
        wraps = "gh stack rebase";
        description = "alias ghsr gh stack rebase";
        body = "gh stack rebase $argv";
      };
      ghss = {
        wraps = "gh stack submit";
        description = "alias ghss gh stack submit";
        body = "gh stack submit $argv";
      };
      ghsv = {
        wraps = "gh stack view";
        description = "alias ghsv gh stack view";
        body = "gh stack view $argv";
      };
      gl = "git l $argv";
      gm = {
        wraps = "git merge";
        description = "alias gm=git merge";
        body = "git merge $argv";
      };
      gnb = {
        wraps = "git checkout -b";
        description = "alias gnb=git checkout -b";
        body = "git checkout -b $argv";
      };
      gp = "git push $argv";
      gpl = "git pull $argv";
      gplr = "git pull --rebase $argv";
      gr = {
        wraps = "git rebase";
        description = "alias gr git rebase";
        body = "git rebase $argv";
      };
      gra = {
        wraps = "git rebase --abort";
        description = "alias gra git rebase --abort";
        body = "git rebase --abort $argv";
      };
      grc = {
        wraps = "git rebase --continue";
        description = "alias grc=git rebase --continue";
        body = "git rebase --continue $argv";
      };
      gs = "git status $argv";
      gst = {
        wraps = "git stash";
        description = "alias gst=git stash";
        body = "git stash $argv";
      };
      gsw = {
        wraps = "git switch";
        description = "alias gsw=git switch";
        body = "git switch $argv";
      };
      ll = {
        description = "List contents of directory using long format";
        body = "eza -lag $argv";
      };
      psa = "ps aux";
      psg = "ps aux | grep $argv";
      weather = "curl v2.wttr.in/Barcelona";
    };
  };
}
