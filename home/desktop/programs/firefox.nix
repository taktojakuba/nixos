{ ... }:
{
    programs.firefox = {
        enable = true;
        package = null;
        profiles.default = { 
            extensions.force = true;
        };
    };
}
