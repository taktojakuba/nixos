{
	networking.hostName = "thinknix";
	imports = [
		./hardware-configuration.nix
		../../modules
        ./kernel.nix
	];

	services.bootvine.enable = true;
    services.firewall.enable = true;
    services.docker.enable = false;
    services.asus.enable = false;
    desktop.sway.enable = false;
    display.greeter = true;
    system.nvidia.enable = false;
    programs.games.enable = false;
}
