{ pkgs, ... }: {
	stylix = {
        base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";
        polarity = "dark";
    };
    programs.firefox.profiles.default.path = "pxoapsn8.default";
}
