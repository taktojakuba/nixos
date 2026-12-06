{ ... }:
{
    qt = {
        enable = true;
        platformTheme.name = "gtk3";
        style.name = "adwaita-dark";
    };
    home.sessionVariables.QT_QPA_PLATFORM = "wayland";
}
