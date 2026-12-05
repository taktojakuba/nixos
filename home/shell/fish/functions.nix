{
  programs.fish.functions = {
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
}
