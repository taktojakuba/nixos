{
  config,
  lib,
  pkgs,
  ...
}:

let
  session = "${pkgs.xorg.xinit}/bin/startx ${pkgs.openbox}/bin/openbox-session";
in
{
  services.xserver = {
    enable = true;
    displayManager.startx.enable = true;
  };

  services.greetd = {
    enable = true;
    settings = {
      initial_session = {
        command = session;
        user = "kuba";
      };
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd '${session}'";
        user = "kuba";
      };
    };
  };

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "gtk";
  };

  environment.systemPackages = [
    pkgs.openbox
    pkgs.xterm
  ];

    environment.etc."xdg/openbox/autostart".text = ''
    ${pkgs.xorg.xset}/bin/xset s off -dpms &
    steam -silent &
    '';
}
