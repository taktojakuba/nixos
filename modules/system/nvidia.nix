{
  config,
  lib,
  pkgs,
  ...
}:

{
    options.system.nvidia.enable = lib.mkEnableOption "nvidia drivers";
    config = lib.mkIf config.system.nvidia.enable {
    hardware.graphics.enable = true;

    services.xserver.videoDrivers = [ "nvidia" ];

    hardware.nvidia = {
        modesetting.enable = true;
        powerManagement.enable = true;
        nvidiaSettings = true;
        open = true;
        prime = {
        offload.enable = true;
            intelBusId = "pci:0:2:0";
            nvidiaBusId = "pci:1:0:0";
        };
    };
    };
}


