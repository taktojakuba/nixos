{ ... }:
{
    programs.firefox = {
        enable = true;
        package = null;
        profiles.default = { 
            path = "hh1kp7t1.default";
            extensions.force = true;
        };
    };
}
