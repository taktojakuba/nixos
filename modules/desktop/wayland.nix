{ pkgs, ... }:

{
	environment.sessionVariables.NIXOS_OZONE_WL = "1";
    xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
	environment.systemPackages = with pkgs; [
		cliphist
		desktop-file-utils
		gsettings-desktop-schemas
		noctalia
		slurp
		swayimg
        swaylock
        swayidle
        yambar
		wf-recorder
		wl-clipboard
		wlr-randr
        wlsunset
		grim
		libdrm
		libxcb
		libxkbcommon
		mako
		rofi
		wayland
		wayland-protocols
		wl-clip-persist
		wlroots
		xkbcomp
		wbg
	];
}
