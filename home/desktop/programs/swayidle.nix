{ pkgs, ... }:
{
	services.swayidle = {
		enable = true;
		timeouts = [
			{ timeout = 300; command = "${pkgs.swaylock}/bin/swaylock -f"; }
		];
		events = [
			{ event = "before-sleep"; command = "${pkgs.swaylock}/bin/swaylock -f"; }
		];
	};
}
