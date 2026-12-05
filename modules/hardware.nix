{
  config,
  lib,
  pkgs,
  ...
}:

{

  programs.dconf.enable = true;
  networking.networkmanager.enable = true;
  services.upower.enable = true;
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  console.keyMap = "us";

  hardware.enableRedistributableFirmware = true;
  hardware.graphics.enable = true;
  hardware.graphics.extraPackages = with pkgs; [
    intel-media-driver
  ];

  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = false;
  services.libinput.enable = true;
  services.power-profiles-daemon.enable = false;
  services.tuned.enable = true;
  services.tuned.ppdSupport = true;
  services.tuned.ppdSettings = {
    main = {
        default = "power-saver";
        battery_detection = true;
    };
    profiles = {
        power-saver = "laptop-battery-powersave";
        balanced = "balanced";
        performance = "throughput-performance";
    };
    battery.balanced = "balanced-battery";
  };
  zramSwap = {
    enable = true;
    memoryPercent = 50;
    algorithm = "zstd";
  };

  services.scx-loader = {
    enable = false;
    config = {
      default_sched = "scx_bpfland";
    };
  };
}
