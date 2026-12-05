{
  config,
  lib,
  pkgs,
  ...
}:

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
  
  time.timeZone = "Europe/Warsaw";
  services.openssh.enable = true;
  systemd.tmpfiles.rules = [
    "d /bin 0755 root root -"
    "L+ /bin/fish - - - - ${pkgs.fish}/bin/fish"
  ];
  environment.binsh = "/run/current-system/sw/bin/fish";
  programs.fish = {
    enable = true;
  };
  nixpkgs.config.allowUnfree = true;
  programs.nix-ld.enable = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  system.stateVersion = "26.05";
}
