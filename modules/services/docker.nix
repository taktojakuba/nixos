{
  config,
  lib,
  pkgs,
  ...
}:

{
    options.services.docker.enable = lib.mkEnableOption "docker service";
    config = lib.mkIf config.services.docker.enable {
        virtualisation.docker = {
            enable = true;
        };
        systemd.services.docker.wantedBy = lib.mkForce [ ];
            environment.systemPackages = with pkgs; [
                docker
                docker-compose
                helm
                kubectl
                minikube
            ];
        };
}


