{
	imports = [
		./hardware-configuration.nix
		../../modules
	];

	services.bootvine.enable = true;
    firewall.enable = true;
}
