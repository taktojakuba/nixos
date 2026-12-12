{ pkgs, ... }:

let
	version = "7.3.8";

	kernel = pkgs.linuxManualConfig {
		inherit (pkgs) stdenv;
		inherit version;
		modDirVersion = "${version}-weebinux";
		src = pkgs.fetchurl {
			url = "https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-${version}.tar.xz";
			hash = "sha256-kuEY837JlxuyD5EUTMWQf6xK94mfYBCWgc4kYuDiLuw=";
		};
		configfile = ./kernel.config;
		allowImportFromDerivation = true;
		features.ia32Emulation = true;
	};
in
{
	boot.kernelPackages = pkgs.linuxPackagesFor kernel;
	boot.initrd.includeDefaultModules = false;
	boot.initrd.allowMissingModules = true;
	boot.kernelParams = [
		"nvme_core.default_ps_max_latency_us=0"
		"pcie_aspm=off"
		"pcie_port_pm=off"
	];
}

