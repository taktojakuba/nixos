{ pkgs, ... }:
{
    stylix = {
        enable = true;
        targets = {
            nvf.enable = false;
            firefox = {
                profileNames = [ "default" ];
                colorTheme.enable = true;
            };
        };
        cursor = {
            package = pkgs.bibata-cursors;
            name = "Bibata-Modern-Classic";
            size = 24;
        };
        fonts = {
            monospace = {
                package = pkgs.fixedsys-excelsior;
                name = "Fixedsys Excelsior 3.01";
            };
            emoji = {
                package = pkgs.twemoji-color-font;
                name = "Twitter Color Emoji";
            };
            serif = {
                package = pkgs.noto-fonts;
                name = "Noto Serif";
            };
            sansSerif = {
                package = pkgs.noto-fonts;
                name = "Noto Sans";
            };
            sizes.terminal = 14;
        };
    };
}
