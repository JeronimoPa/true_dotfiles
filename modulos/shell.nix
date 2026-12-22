{pkgs, config, ...}:
{
		programs.zsh.enable = true;
		programs.zsh.enableCompletion = true;
		programs.nh = {
			enable = true;
			clean.enable = true;
			clean.extraArgs = "--keep 4";
			#flake = "/home/jeronimo/.dotfiles"; # sets NH_OS_FLAKE variable for you
		};

  environment.sessionVariables = {
    NH_FLAKE = "/home/jeronimo/.dotfiles";
  };
  environment.systemPackages = with pkgs; [
  	rom
  	(writeShellScriptBin "Descargar_Música" ''
    		param1=$1 #URL
    		param2=$2 #Autor
    		param3=$3 #Album
		
		mkdir -p "$HOME/Música/$param3"
    		
		yt-dlp -x --audio-format mp3 --add-metadata --embed-thumbnail \
      		--autonumber-start 1 --cookies-from-browser firefox \
      		-o "$HOME/Música/$param3/[%(autonumber)02d]+ %(title)s.%(ext)s" "$param1";
			
		nix-shell -p python312Packages.mutagen --run "python3 ~/musica.py '$param2' '$param3'"

  '')

  	(writeShellScriptBin "nxinstall" ''
		sudo -v && sudo nixos-rebuild switch --flake ~/.dotfiles --log-format internal-json -v |& rom
		  '')
  	(writeShellScriptBin "hminstall" ''
		home-manager switch --flake ~/.dotfiles --log-format internal-json -v |& rom
  '')
];
}
