{ pkgs, ... }: {
	stylix = {
        #image = ../mandelbrot10.png;
        base16Scheme = "${pkgs.base16-schemes}/share/themes/ayu-dark.yaml";
        polarity = "dark";
    };
    programs.firefox.profiles.default.path = "hh1kp7t1.default";
}
