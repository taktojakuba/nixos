{config, lib, ... }:
{
    options.services.firewall.enable = lib.mkEnableOption "firewall service";
    config = lib.mkIf config.services.firewall.enable {
    networking ={
        nftables.enable = true;
        firewall = {
            enable = true;
            allowedTCPPorts = [ ];
            allowedUDPPorts = [ ];
            logRefusedConnections = false;
            checkReversePath = "strict";
        };
        networkmanager = {
            enable = true;
            wifi.macAddress = "random";
            wifi.scanRandMacAddress = true;
        };
    };
    };
}
