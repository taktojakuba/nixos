{ lib, config, ... }: {
	programs.nvf = {
		enable = true;
		settings.vim = {
			options = {
				tabstop = 4;
				shiftwidth = 4;
			};

			theme = {
				enable = true;
				name = "base16";
				base16-colors = {
					inherit (config.lib.stylix.colors.withHashtag)
						base00
						base01
						base02
						base03
						base04
						base05
						base06
						base07
						base08
						base09
						base0A
						base0B
						base0C
						base0D
						base0E
						base0F
						;
				};
			};

			dashboard.alpha = {
				enable = true;
				theme = null;
				opts.margin = 0;
				layout = [
					{
						type = "padding";
						val = lib.mkLuaInline "function() return math.max(0, math.floor((vim.api.nvim_win_get_height(0) - 6) / 2)) end";
					}
					{
						type = "text";
						val = [
							"██╗    ██╗███████╗███████╗██████╗ ██╗   ██╗██╗███╗   ███╗"
							"██║    ██║██╔════╝██╔════╝██╔══██╗██║   ██║██║████╗ ████║"
							"██║ █╗ ██║█████╗  █████╗  ██████╔╝██║   ██║██║██╔████╔██║"
							"██║███╗██║██╔══╝  ██╔══╝  ██╔══██╗╚██╗ ██╔╝██║██║╚██╔╝██║"
							"╚███╔███╔╝███████╗███████╗██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║"
							" ╚══╝╚══╝ ╚══════╝╚══════╝╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝"
						];
						opts = {
							position = "center";
							hl = "Type";
						};
					}
					{
						type = "padding";
						val = 2;
					}
				];
			};
			statusline.lualine = {
				enable = true;
				setupOpts.options.theme = "base16";
			};
			telescope.enable = true;
			autocomplete.nvim-cmp.enable = true;
			filetree.nvimTree.enable = true;
			filetree.nvimTree.openOnSetup = false;
			filetree.nvimTree.mappings.toggle = "<leader>b";

			clipboard = {
				enable = true;
				registers = "unnamedplus";
			};

			binds.whichKey.enable = true;
			git.gitsigns.enable = true;
			autopairs.nvim-autopairs.enable = true;
			comments.comment-nvim.enable = true;
			presence.cord-nvim = {
				enable = true;
				setupOpts = {
					display = {
						theme = "void";
						flavor = "dark";
						view = "auto";
						swap_fields = false;
						swap_icons = false;
					};
					timestamp = {
						enabled = true;
						reset_on_idle = false;
						reset_on_change = false;
					};
					idle = {
						enabled = false;
					};
					variables = true;
					text = {
						editing = "Editing \${filename}";
						viewing = "Viewing \${filename}";
						workspace = "In \${workspace}";
						file_browser = "Browsing files in \${name}";
						terminal = "Running commands in \${name}";
						dashboard = "dashboard";
					};
				};
			};

			tabline.nvimBufferline.enable = true;
			tabline.nvimBufferline.mappings = {
				cycleNext = "<C-q>";
				cyclePrevious = "<C-e>";
				closeCurrent = "<C-w>";
			};
			visuals.nvim-web-devicons.enable = true;
			visuals.indent-blankline.enable = true;

			terminal.toggleterm.enable = true;
			terminal.toggleterm.mappings.open = "<leader>t";

			languages = {
				enableTreesitter = true;
				enableExtraDiagnostics = true;
				nix.enable = true;
				python.enable = true;
				lua.enable = true;
				fish.enable = true;
				cmake.enable = true;
				env.enable = true;
				json.enable = true;
				json5.enable = true;
				just.enable = true;
				make.enable = true;
				markdown.enable = true;
				toml.enable = true;
				xml.enable = true;
				yaml.enable = true;
				angular.enable = true;
				css.enable = true;
				html.enable = true;
				php.enable = true;
				scss.enable = true;
				svelte.enable = true;
				tsx.enable = true;
				twig.enable = true;
				typescript.enable = true;
				vue.enable = true;
				rust.enable = true;
				java.enable = true;
				clang.enable = true;
			};
			keymaps = [
				{
					key = "<leader>cd";
					mode = "n";
					action = "<cmd>NvimTreeFocus<CR>";
					silent = true;
				}
				{
					key = "<C-a>";
					mode = "n";
					action = "ggVG";
				}
			];
		};
	};
}

