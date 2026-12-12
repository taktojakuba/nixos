{ ... }:
{
    fileSystems."/ssd" = {
        device = "/dev/disk/by-label/ssdgames";
        fsType = "ext4";
        options = [
            "rw"
            "relatime"
        ];
    };
}

