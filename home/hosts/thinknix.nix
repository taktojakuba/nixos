{ pkgs, ... }: {
	stylix = {
        base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-soft.yaml";
        polarity = "dark";
    };
    programs.firefox.profiles.default.path = "hh1kp7t1.default";
}
