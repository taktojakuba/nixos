{ pkgs, ... }:

{
	systemd.tmpfiles.rules = [
		"L+ /usr/bin/bash - - - - ${pkgs.bashInteractive}/bin/bash"
		"L+ /usr/bin/fish - - - - ${pkgs.fish}/bin/fish"
	];

	programs.fish.enable = true;

	# The nixpkgs `binsh` snippet migrates the old /bin directory by moving it
	# to /.bin.tmp. If that cleanup was interrupted, a stale directory is left
	# behind and activation fails with:
	#   mv: cannot overwrite non-directory '/bin' with directory '/.bin.tmp'
	# Drop it before `binsh` runs so the migration can finish. The name sorts
	# before `binsh`, which puts this snippet first in the activation script.
	system.activationScripts.aaaRemoveStaleBinTmp = ''
		if [ -d /.bin.tmp ] && [ ! -L /.bin.tmp ]; then
			rm -rf /.bin.tmp
		fi
	'';
}
