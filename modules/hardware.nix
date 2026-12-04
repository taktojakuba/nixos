{
  config,
  lib,
  pkgs,
  ...
}:

{
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = false;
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
    enable = true;
    config = {
      default_sched = "scx_bpfland";
    };
  };
  # Second games disk (sda, ext4, labeled "ssdgames")
  fileSystems."/ssd" = {
    device = "/dev/disk/by-label/ssdgames";
    fsType = "ext4";
    options = [
      "rw"
      "relatime"
    ];
  };
    services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
    };
}
