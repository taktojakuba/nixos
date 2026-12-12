{ lib, pkgs, config, ... }:

{
	options.display.greeter = lib.mkEnableOption "login greeter";

	config = {
		programs.dconf.enable = true;

		security.pam.services.swaylock = { };

		xdg.portal = {
			enable = true;
			config.common.default = [
				"gtk"
				"wlr"
			];
		};

		services.greetd = {
			enable = true;
			useTextGreeter = true;
			settings = {
				default_session = {
                    command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd 'weebwl'";
					user = "kuba";
				};
				initial_session = lib.mkIf (!config.display.greeter) {
					command = "sway --unsupported-gpu";
					user = "kuba";
				};
			};
		};
	};
}
