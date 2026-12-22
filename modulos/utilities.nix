{pkgs,lib, ...}:
{
	boot.kernel.sysctl."vm.swappiness" = 10;
	environment.sessionVariables = {
		PATH = [ "$HOME/.local/bin" ];
	};
	services.syncthing = {
		dataDir = "/home/jeronimo";
		enable = true;
		user = "jeronimo";
	};
	nixpkgs.config.permittedInsecurePackages = [
		"electron-39.8.10"
	];
	networking.networkmanager.enable = true;
	networking.firewall.allowedTCPPorts = [ 8384 ];
	nixpkgs.config.allowUnfree = true;
	hardware.firmware = [pkgs.linux-firmware];

	#services.gnome.gnome-keyring.enable = true;
	#programs.ssh.startAgent = true;
	programs.tmux={
		enable = true;
		baseIndex = 1;
		terminal = "screen-256color";
		shortcut = "a";
		package = pkgs.tmux;
	};
	programs.gnupg.agent = {
		enable = true;
		enableSSHSupport = false;
	};
	services.ratbagd.enable = true;
	security.polkit.enable = true;
	programs.appimage = {
		enable = true;
		binfmt = true;
	};
	

	xdg.mime.defaultApplications = {
		"text/html" = 				"firefox.desktop";
		"x-scheme-handler/http" = 	"firefox.desktop";
		"x-scheme-handler/https" = 	"firefox.desktop";
		"application/pdf" =			"firefox.desktop";
		#"image" = 					"desktop";
		"video/mp4" = 				"vlc.desktop";
      	"inode/directory" = [ "thunar.desktop" ];
	};



	environment.systemPackages = with pkgs; [
		guvcview
		logseq

		pulseaudio

		zip

		openssl

		piper
		networkmanagerapplet
		python314
		python314Packages.dbus-python
		tmuxinator

		impala
		unzip

		seahorse


		xclip

		starship

		alsa-utils

		libreoffice

		tree
		#neovim
		#clases 
		home-manager
		#entornos de desarrollo
		vscodium

		#git cabrón
		git

		#c y c++
		gcc


		#tomar notas
		obsidian

		#git
		lazygit

		#tor
		tor-browser

		#music
		vlc

		#discord
		discord

		#audio control
		pavucontrol

		# C#
		dotnet-sdk

		#python
		##python312

		#descomprimir rar
		unrar

		#acceder al movil
		scrcpy

		#comics
		mcomix

		exiftool
		yt-dlp

		#java
		jdk

		#streaming
		obs-studio

		p7zip

		wireguard-tools
	];
	networking.firewall.checkReversePath = "loose";
	services.emacs.enable = true;

	#fucking firefox
	programs.firefox=
	{
		enable = true;

		policies = {
			Bookmarks=[
			{
				Title = "Campus Virtual";
				URL = "https://campusvirtual.uca.es/";
				Placement = "toolbar";
			}
			{
				Title = "Claude";
				URL = "https://claude.ai/new";
				Placement = "toolbar";
			}
			{
				Title = "Gmail";
				URL = "https://mail.google.com/mail/u/0/#inbox";
				Placement = "toolbar";
			}
			{
				Title = "NixOS Search";
				URL = "https://search.nixos.org/";
				Placement = "toolbar";
			}
			{
				Title = "MyNixOS";
				URL = "https://mynixos.com/";
				Placement = "toolbar";
			}
			];
			ExtensionSettings = {
				"uBlock0@raymondhill.net" = {
					installation_mode = "force_installed";
					install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
				};
				"jid1-MnnxcxisBPnSXQ@jetpack" = {
					installation_mode = "force_installed";
					install_url = "https://addons.mozilla.org/firefox/downloads/latest/privacy-badger17/latest.xpi";
				};
				"{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
					installation_mode = "force_installed";
					install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
				};
			};
			Preferences = {
# Distribución exacta de barras, espacios, botones y extensiones fijadas
				"browser.uiCustomization.state" = {
					Value = ''{"placements":{"widget-overflow-fixed-list":[],"unified-extensions-area":["_446900e4-71c2-419f-a6a7-df9c091e268b_-browser-action"],"nav-bar":["sidebar-button","back-button","forward-button","stop-reload-button","customizableui-special-spring1","vertical-spacer","urlbar-container","customizableui-special-spring2","downloads-button","fxa-toolbar-menu-button","reset-pbm-toolbar-button","unified-extensions-button","firefox-view-button","alltabs-button","ublock0_raymondhill_net-browser-action","jid1-mnnxcxisbpnsxq_jetpack-browser-action","_d7742d87-e61d-4b78-b8a1-b469842139fa_-browser-action","smartwindow-group-tabs-button","ai-window-toggle"],"toolbar-menubar":["menubar-items"],"TabsToolbar":[],"vertical-tabs":["tabbrowser-tabs"],"PersonalToolbar":["personal-bookmarks"]},"seen":["reset-pbm-toolbar-button","developer-button","screenshot-button","_446900e4-71c2-419f-a6a7-df9c091e268b_-browser-action","ublock0_raymondhill_net-browser-action","jid1-mnnxcxisbpnsxq_jetpack-browser-action","_d7742d87-e61d-4b78-b8a1-b469842139fa_-browser-action","smartwindow-group-tabs-button","ai-window-toggle"],"dirtyAreaCache":["nav-bar","vertical-tabs","PersonalToolbar","TabsToolbar","toolbar-menubar","unified-extensions-area"],"currentVersion":28,"newElementCount":3}'';
					Status = "default";
				};

# Activar las pestañas verticales para que coincidan con tu layout
				"sidebar.revamp" = {
					Value = true;
					Status = "default";
				};
				"sidebar.verticalTabs" = {
					Value = true;
					Status = "default";
				};
			};
		};
	};
	services.printing.enable = true;

# Enable sound with pipewire.
	security.rtkit.enable = true;
	services.pulseaudio.enable = false;
	services.pipewire = {
		enable = true;
		wireplumber.enable = true;
	};
	#services.pipewire.wireplumber.extraConfig."51-disable-cards" = {
	#	"monitor.alsa.rules" = [
	#	{
	#		matches = [
	#		{ "device.name" = "alsa_card.pci-0000_03_00.1"; }
	#		{ "device.name" = "alsa_card.pci-0000_07_00.6"; }
	#		];
	#		actions.update-props = { "device.disabled" = true; };
	#	}
	#	];
	#};
# Auto-mute en alsa desactivado
#services.xserver.desktopManager.xfce.enable = true;
# Enable touchpad support (enabled default in most desktopManager).
# services.xserver.libinput.enable = true;

#nerdfonts para las apps
#fonts.packages = with pkgs; [ nerdfonts ];
	fonts.packages = [] ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);
}
