{ config, ... }:
let
	c = config.lib.stylix.colors;
	lbl = text: { label.content.string = { inherit text; foreground = "${c.base0B}ff"; }; };
	open = lbl "[";
	close = lbl "]";
	sep = lbl " / ";
in
{
	programs.yambar = {
		enable = true;
        package = null;
		settings.bar = {
			location = "top";
			height = 26;
			background = "${c.base00}ff";
			foreground = "${c.base05}ff";
			font = "Fixedsys Excelsior 3.01:pixelsize=14";
			center = [
				open
				{ clock.content.string.text = "{time}"; }
				close
			];
			right = [
				open
                { cpu = { poll-interval = 2000; content.map.conditions."id < 0".string.text = "cpu {cpu}%"; }; }
                sep
				{ mem = { poll-interval = 2000; content.string.text = "ram {percent_used}%"; }; }
				sep
			    { network.content.map.conditions."name == wlp0s20f3".string.text = "{ssid}"; }
                sep
				{ battery = { name = "BAT0"; poll-interval = 250; content.string.text = "bat {capacity}%"; }; }
				sep
				{ alsa = { card = "default"; mixer = "Master"; content.string.text = "vol {percent}%"; }; }
				close
			];
		};
	};
}
