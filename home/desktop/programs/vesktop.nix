{ ... }:
{
	programs.vesktop = {
		enable = true;
		package = null;
		vencord = {
            extraQuickCss = ''
	            :root {
		            --corner-radius: 0px !important;
	            }
	            * {
		            border-radius: 0 !important;
		            font-family: "Fixedsys Excelsior 3.01" !important;
	            }
                [class*="avatar"] foreignObject,
                [class*="avatar"] mask,
                [class*="avatar"] svg {
                    clip-path: none !important;
                    mask: none !important;
                }
            '';
			settings = {
				disableBackgroundOptimization = true;
				plugins = {
					AnonymiseFileNames = { enabled = true; anonymiseByDefault = true; };
					ClearURLs.enabled = true;
					FakeNitro.enabled = true;
					MessageLogger = {
						enabled = true;
						logDeletedAttachments = true;
						inlineEdits = true;
					};
					WebKeybinds.enabled = true;
					WebScreenShareFixes.enabled = true;
				};
			};
		};
	};
}
