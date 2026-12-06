{ ... }: 

{
    programs.cava = {
        enable = true;
        package = null;
        settings = { 
            general = { 
                bar_width = 4;
                bar_spacing = 3;
            };
        };
    };
}
