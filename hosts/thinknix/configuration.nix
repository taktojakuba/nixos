{
	imports = [
		./hardware-configuration.nix
		../../modules
        ./kernel.nix
	];

	services.bootvine.enable = true;
    services.firewall.enable = true;
    services.docker.enable = false;
    services.asus.enable = false;
    desktop.sway.enable = true;
}
