{
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    autoconf
    automake
    binutils
    cargo
    clang
    clang-tools
    cmake
    direnv
    gcc
    gdb
    gh
    git
    gnumake
    go
    jdk
    jq
    just
    meson
    ninja
    nodejs
    pkg-config
    prettier
    (python3.withPackages (ps: [ ps.pywayland ps.pillow]))
    ruff
    rustc
    vim
    yq
    zig
  ];
}
