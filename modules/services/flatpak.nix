{
	services.flatpak = {
		enable = true;
		remotes = [
			{
				name = "flathub";
				location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
			}
		];
		packages = [
			{
				appId = "com.bambulab.BambuStudio";
				origin = "flathub";
			}
			{
				appId = "com.valvesoftware.SteamLink";
				origin = "flathub";
			}
		];
	};
}
