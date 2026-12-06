{ pkgs, ... }:

{
	gtk = {
		enable = true;
		colorScheme = "dark";
		theme = {
			name = "Adwaita-dark";
			package = pkgs.gnome-themes-extra;
		};

		# Stock Adwaita icons.
		iconTheme = {
			name = "Adwaita";
			package = pkgs.adwaita-icon-theme;
		};
	};
}
