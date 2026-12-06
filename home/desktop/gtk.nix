{ pkgs, ... }:

{
	gtk = {
		enable = true;
		# Stock Adwaita icons.
		iconTheme = {
			name = "Adwaita";
			package = pkgs.adwaita-icon-theme;
		};
	};
}
