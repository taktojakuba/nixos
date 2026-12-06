{ config, ... }:
let
	inherit (config.lib.formats.rasi) mkLiteral;
in
{
	programs.rofi = {
		enable = true;
		theme = {
			window = {
				location = mkLiteral "west";
				anchor = mkLiteral "west";
				width = mkLiteral "300px";
				border = mkLiteral "1px";
				border-radius = mkLiteral "0";
				padding = mkLiteral "0";
			};
			mainbox.spacing = mkLiteral "0";
			inputbar = {
				border = mkLiteral "0 0 1px 0";
				border-radius = mkLiteral "0";
				padding = mkLiteral "10px 12px";
				spacing = mkLiteral "8px";
			};
			listview = {
				spacing = mkLiteral "0";
				lines = 8;
				scrollbar = false;
			};
			"element, element-text, element-icon".border-radius = mkLiteral "0";
			element.padding = mkLiteral "8px 12px";
			message = {
				border = mkLiteral "0 0 1px 0";
				border-radius = mkLiteral "0";
				padding = mkLiteral "8px 12px";
			};
		};
	};
}
