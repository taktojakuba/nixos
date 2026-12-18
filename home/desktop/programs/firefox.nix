{ ... }:
{
    programs.firefox = {
        enable = true;
        package = null;
        profiles.default = { 
            extensions.force = true;
            userChrome = builtins.readFile ./userChrome.css;
        };
    };
}
