{
  services.upower.enable = true;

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
