{ lib, pkgs, ... }: {
	programs.tmux = {
		enable = true;
		clock24 = true;
		keyMode = "vi";
		baseIndex = 1;
		terminal = "tmux-256color";
    plugins = with pkgs.tmuxPlugins; [
	    sensible
	    resurrect
	  {
		  plugin = continuum;
		  extraConfig = ''
			  set -g @continuum-restore 'on'
			  set -g @continuum-save-interval '5'
		  '';
	  }
    ];
		extraConfig = ''
      set -g mouse on
      set -g pane-base-index 1
      set -g renumber-windows on
      set -ga terminal-overrides ",*:RGB"
      set -g set-clipboard on

      set -g status-position bottom
      set -g status-interval 1
      set -g status-left-length 40
      set -g status-right-length 80

      unbind %
      unbind '"'

      set -g prefix M-b
      bind M-b send-prefix

      bind -n M-t new-window -c "#{pane_current_path}"
      bind -n M-w kill-pane
      bind -n M-q kill-window

      bind -n M-r split-window -h -c "#{pane_current_path}"
      bind -n M-f split-window -v -c "#{pane_current_path}"

      bind -n M-Left  select-pane -L
      bind -n M-Down  select-pane -D
      bind -n M-Up    select-pane -U
      bind -n M-Right select-pane -R
    ''
		+ lib.concatMapStrings (n: "bind -n M-${toString n} select-window -t ${toString n}\n") (
			lib.range 1 9
		);
	};
}

