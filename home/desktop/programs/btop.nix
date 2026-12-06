{ ... }:

{
    programs.btop = {
        enable = true;
        package = null;
        settings = {
            rounded_corners = false;
            graph_symbol = "block";
            update_ms = 100;
            tty_mode = true;
            theme_background = false;
        };
    };
}
