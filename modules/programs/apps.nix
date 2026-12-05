{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    bitwarden-cli
    bluetuith
    brightnessctl
    btop
    cava
    fastfetch
    firefox
    fzf
    jetbrains.idea
    jetbrains.webstorm
    vscode
    libnotify
    matugen
    mpv
    p7zip
    playerctl
    rsync
    spotify
    unzip
    wget
    wiremix
    yazi
    zip
    tokei
    osu-lazer-bin
    foot
    localsend
    vesktop
    supertuxkart
    mcomix
    krita
    opencode
  ];
}
