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

        weebwl.url = "github:taktojakuba/weebwl";
        weebwl.inputs.nixpkgs.follows = "nixpkgs";

        justfetch.url = "github:taktojakuba/justfetch";
        justfetch.inputs.nixpkgs.follows = "nixpkgs";

        justmanage.url = "github:taktojakuba/justmanage";
        justmanage.inputs.nixpkgs.follows = "nixpkgs";

        ytm.url = "github:peternaame-boop/ytm-player";
        ytm.inputs.nixpkgs.follows = "nixpkgs";

	};
	outputs = { nixpkgs, home-manager, stylix, nvf, nix-flatpak, weebwl, justfetch, ytm, justmanage, ... }:
	{
		nixosConfigurations = nixpkgs.lib.genAttrs [ "thinknix" "nixasus" ] (
			host:
			nixpkgs.lib.nixosSystem {
				system = "x86_64-linux";
				modules = [
					nix-flatpak.nixosModules.nix-flatpak
                    {
                        environment.systemPackages = [
                            weebwl.packages.x86_64-linux.default
                            justfetch.packages.x86_64-linux.default
                            ytm.packages.x86_64-linux.default
                            justmanage.packages.x86_64-linux.default
                        ];
                    }
					./hosts/${host}/configuration.nix
				];
			}
		);
        homeConfigurations = nixpkgs.lib.listToAttrs (
	        map (host: {
		        name = "kuba@${host}";
		        value = home-manager.lib.homeManagerConfiguration {
			    pkgs = nixpkgs.legacyPackages."x86_64-linux";
			    modules = [
				    nvf.homeManagerModules.default
				    stylix.homeModules.stylix
				    ./home/default.nix
				    ./home/hosts/${host}.nix
			    ];
		    };
	        }) [ "thinknix" "nixasus" ]
        );
	};
}
