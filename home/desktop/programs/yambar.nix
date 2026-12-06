{ config, ... }:
let
	c = config.lib.stylix.colors;
	bg = "${c.base00}ff";
	str = text: { string = { inherit text; deco.background.color = bg; }; };
	lbl = text: { label.content.string = { inherit text; foreground = "${c.base0B}ff"; deco.background.color = bg; }; };
	open = lbl " [ ";
	close = lbl " ] ";
	sep = lbl " / ";
in
{
	programs.yambar = {
		enable = true;
		package = null;
		settings.bar = {
			location = "top";
			height = 26;
			background = "00000000";
			foreground = "${c.base05}ff";
			font = "Fixedsys Excelsior 3.01:pixelsize=16";
			spacing = 0;
			left-margin = 0;
			left = [
				open
				{ cpu = { poll-interval = 2000; content.map.conditions."id < 0" = str "cpu {cpu}%"; }; }
				sep
				{ mem = { poll-interval = 2000; content = str "ram {percent_used}%"; }; }
				sep
				{ network.content.map.conditions."name == wlp0s20f3" = str "{ssid}"; }
				sep
				{ battery = { name = "BAT0"; poll-interval = 250; content = str "bat {capacity}%"; }; }
				sep
				{ alsa = { card = "default"; mixer = "Master"; content = str "vol {percent}%"; }; }
				sep
				{ clock.content = str "{time}"; }
				close
			];
		};
	};
}
