{
	networking.hostName = "nixasus";
	imports = [
		./hardware-configuration.nix
        ./disk.nix
		../../modules
        ./kernel.nix
	];

	services.bootvine.enable = true;
    services.firewall.enable = false;
    services.docker.enable = true;
    services.asus.enable = true;
    desktop.sway.enable = true;
    display.greeter = false;
    system.nvidia.enable = true;
    programs.games.enable = true;
}
