{
  networking.hostName = "thinknix";

  networking.networkmanager = {
    enable = true;
    dns = "default";
    insertNameservers = [
      "1.1.1.1"
      "1.0.0.1"
    ];
    settings.main.rc-manager = "symlink";
  };

  services.openssh.enable = true;
}
