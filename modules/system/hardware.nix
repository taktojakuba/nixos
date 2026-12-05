{ pkgs, ... }:

{
	hardware.enableRedistributableFirmware = true;

	hardware.graphics.enable = true;
	hardware.graphics.extraPackages = with pkgs; [
		intel-media-driver
	];

	hardware.bluetooth.enable = true;
	hardware.bluetooth.powerOnBoot = false;

	services.libinput.enable = true;
	hardware.opentabletdriver.enable = true;
}
