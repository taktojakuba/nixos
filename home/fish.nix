{ config, pkgs, ... }: {
  programs.fish = {
    interactiveShellInit = "
            set fish_greeting
            jf
    ";
    enable = true;
    generateCompletions = true;

    shellAliases = {
      rebuild-home = "nh home switch";
      rebuild = "nh os switch";

      ga = "git add -A";
      gi = "git init";
      gc = "git commit -m";
      gp = "git push";
      gs = "git status";
      gu = "git pull";

      mkdir = "mkdir -p";
      cd = "cs";

      gpp = "g++";

      ls = "ls -Alh --color=auto --group-directories-first";

      clear = "printf '\\033[H\\033[2J\\033[3J'";
    };

    functions = {
      cs = {
        body = "z $argv && ls";
      };

      memf = {
        body = ''
          set -l pid (pidof $argv[1])
          if test -z "$pid"
            return 1
          end
          awk '/^Pss:/ {printf "%.2f MiB\n", $2/1024}' "/proc/$pid/smaps_rollup"
        '';
      };

      fish_prompt = {
        body = ''
          set_color brblack
          printf '%s@%s:%s ' (whoami) (hostname) $PWD
          printf '$ '
        '';
      };
    };
  };

  programs.zoxide.enable = true;
  programs.zoxide.enableFishIntegration = true;
}
