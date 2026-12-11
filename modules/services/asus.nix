{config,lib, ... }:
{
    options.services.asus.enable = lib.mkEnableOption "asus service";
    config = lib.mkIf config.services.asus.enable {
        services.supergfxd.enable = true;
        services.asusd.enable = true;
    };
}

