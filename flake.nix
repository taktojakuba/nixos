{
	description = "taktojakuba's nixos configuration for thinknix and nixasus";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

		home-manager.url = "github:nix-community/home-manager";
		home-manager.inputs.nixpkgs.follows = "nixpkgs";

		stylix.url = "github:nix-community/stylix";
		stylix.inputs.nixpkgs.follows = "nixpkgs";

		nvf.url = "github:notashelf/nvf";
		nvf.inputs.nixpkgs.follows = "nixpkgs";

		nix-flatpak.url = "github:gmodena/nix-flatpak";
	};
	outputs = { nixpkgs, home-manager, stylix, nvf, nix-flatpak, ... }:
	{
		nixosConfigurations = nixpkgs.lib.genAttrs [ "thinknix" "nixasus" ] (
			host:
			nixpkgs.lib.nixosSystem {
				system = "x86_64-linux";
				modules = [
					nix-flatpak.nixosModules.nix-flatpak
					./hosts/${host}/configuration.nix
				];
			}
		);
		homeConfigurations.kuba = home-manager.lib.homeManagerConfiguration {
			pkgs = nixpkgs.legacyPackages."x86_64-linux";
			modules = [
				nvf.homeManagerModules.default
				stylix.homeModules.stylix
				./home/default.nix
			];
		};
	};
}
