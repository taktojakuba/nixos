{ pkgs, ... }:

{
	systemd.tmpfiles.rules = [
		"d /bin 0755 root root -"
		"L+ /bin/fish - - - - ${pkgs.fish}/bin/fish"
	];

	programs.fish.enable = true;
}
