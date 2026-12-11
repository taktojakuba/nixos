{
	programs.fish.shellAliases = {
		rebuild-home = "nh home switch";
		rebuild = "nh os switch";

		ga = "git add -A";
		gi = "git init";
		gc = "git commit -m";
		gp = "git push";
		gs = "git status";
		gu = "git pull";

		mkdir = "mkdir -p";
		cd = "cs";

		gpp = "g++";
    
		ls = "ls -Alh --color=auto --group-directories-first";

		clear = "printf '\\033[H\\033[2J\\033[3J'";

		tmux = "tmux new-session -A -s main";

        py = "python";

        bltui = "bluetuith";
	};
}
