{ pkgs, ... }:

{
	systemd.tmpfiles.rules = [
		"L+ /usr/bin/bash - - - - ${pkgs.bashInteractive}/bin/bash"
		"L+ /usr/bin/fish - - - - ${pkgs.fish}/bin/fish"
	];

	programs.fish.enable = true;
}
