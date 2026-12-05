{ pkgs, ... }:

{
  programs.dconf.enable = true;

  services.xserver = {
    enable = false;
    displayManager.lightdm.enable = false;
  };

  xdg.portal = {
    enable = true;
    config.common.default = [
      "gtk"
      "wlr"
    ];
  };

  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd 'weebwl'";
        user = "kuba";
      };
    };
  };
}
