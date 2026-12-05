{
  imports = [
    ./aliases.nix
    ./functions.nix
  ];

  programs.fish = {
    enable = true;
    generateCompletions = true;

    interactiveShellInit = ''
      set fish_greeting
      jf
    '';
  };
}
