{pkgs,config, ... }:
{

	environment.systemPackages = with pkgs; [
#ISI
		lazydocker
#maven
#jetbrains.idea

#IA
			clips
			vscode

#DA
			gnumake
			gnuplot
			xdot
			gdb
			hyperfine

#colaborador
			clang_multi
			clang-tools
			cbmc




#c y cpp
			dotnet-sdk_9

#PNET
			nodejs
			postman
			mongodb-compass

#ABD y TABD
			dbeaver-bin



			terraform
			kind
			kubectl
			azure-cli
			];
			
	programs.nix-ld.enable = true;
	programs.nix-ld.libraries = with pkgs;[
		llvmPackages_18.llvm
			jdk
			glibc_multi
			freetype
			pkgs.pkgsi686Linux.bzip2
	];	



#users.users.jeronimo.extraGroups = [ "docker" ];
	virtualisation.docker.rootless = {
		enable = true;
		setSocketVariable = true;
	};
	virtualisation.docker.enable = false;
	#systemd.services."user@".serviceConfig.Delegate = "cpu cpuset io memory pids";
#mysql para bd
	services.mysql={
		enable = true;
		package = pkgs.mariadb;
	};
#postgresql para ABD
	services.postgresql=
	{
		enable = true;
	};

}

