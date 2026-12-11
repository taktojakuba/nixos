{config, lib, ... }:
{
    options.firewall.enable = lib.mkEnableOption "firewall";
    config = lib.mkIf config.firewall.enable {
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
