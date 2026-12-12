{ pkgs, lib, ... }:
{
    programs.swaylock = {
        enable = true;
        package = pkgs.swaylock-effects;
        settings = {
            screenshots = true;
            effect-blur = "7x5";
            inside-color = lib.mkForce "00000000";
            inside-clear-color = lib.mkForce "00000000";
            inside-ver-color = lib.mkForce "00000000";
            inside-wrong-color = lib.mkForce "00000000";
            inside-caps-lock-color = lib.mkForce "00000000";
        };
    };
}
