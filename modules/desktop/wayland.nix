{ pkgs, ... }:

{
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  environment.systemPackages = with pkgs; [
    cliphist
    desktop-file-utils
    gsettings-desktop-schemas
    noctalia
    slurp
    swayimg
    wf-recorder
    wl-clipboard
    wlr-randr
    grim
    libdrm
    libxcb
    libxkbcommon
    mako
    ironbar
    rofi
    wayland
    wayland-protocols
    wl-clip-persist
    wlroots
    xkbcomp
    wbg
  ];
}
