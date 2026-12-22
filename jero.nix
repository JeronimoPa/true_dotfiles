{ pkgs,lib ,config,... }:

{

	nixpkgs.config.allowUnfree = true;
	imports =
		[./home-manager/vim.nix];
	# Home Manager needs a bit of information about you and the paths it should
	# manage.
	home.username = "jeronimo";
	home.homeDirectory = "/home/jeronimo";

	# This value determines the Home Manager release that your configuration is
	# compatible with. This helps avoid breakage when a new Home Manager release
	# introduces backwards incompatible changes.
	#
	# You should not change this value, even if you update Home Manager. If you do
	# want to update the value, then make sure to first check the Home Manager
	# release notes.
	home.stateVersion = "26.11"; # Please read the comment before changing.
	#consola y configuración
	programs.alacritty = {
		enable = true;
		settings = {
			window = 
			{
				opacity = 0.75;
			};
			font = 
				{
					size = 16;
				};
			font.normal = 
				{
					family = "Iosevka Nerd Font";
					style = "regular";
				};
			terminal.shell.program="${pkgs.zsh}/bin/zsh";
		};
	};
	programs.zsh={
		enable = true;
		#enableCompletion = true;
		oh-my-zsh={ 
			enable = true;
			theme = "jonathan";
		};
	};
	#  nixpkgs.config.allowUnfree = true;
	#  programs.kitty = {
	#	enable = true;
	#	font = {
	#		name = "ProggyClean Nerd Font";
	#		size = 32;
	#	};
	#	settings = {
	#		confirm_os_window_close=0;
	#		#shell = "${pkgs.bash}";
	#	};
	#enableBashIntegration = false;
	#};
	#services.easyeffects.enable=true;
	home.pointerCursor = {
		enable= true;
		gtk.enable = true;
		x11.enable = true;
		package = pkgs.bibata-cursors; # o el paquete del tema que quieras
		name = "Bibata-Modern-Ice";
		size = 24;
	};
	gtk = {
		enable = true;
		theme = {
			name = "Adwaita-dark";
			package = pkgs.gnome-themes-extra;
		};
		iconTheme = {
			name = "Papirus-Dark";
			package = pkgs.papirus-icon-theme;
		};
		gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
		gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
	};

# Para apps GTK4/libadwaita y navegadores que leen esta preferencia
	dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

	qt = {
		enable = true;
		platformTheme.name = "gtk3";   # las apps Qt copian el tema GTK
		style.name = "adwaita-dark";
	};
#	programs.bash =
#		{
#			enable = true;
#			#			initExtra = ''
#			#if [[ "$TERM" == "alacritty"* ]]; then
#			#	eval "$(starship init bash)"
#			#fi
#			#			'';
#		};

	#programs.ahoviewer,
	#programs.starship =
	#{
	#enable = true;
	#};
	programs.git={
		enable = true;
		settings = {
			user.email = "jeropan04@gmail.com";
			user.name = "Jerónimo";
			pull.rebase = true;        # git pull uses rebase
			rebase.autoStash = true;   # stash automatically during rebase
			#push.default = ;
		};
		lfs.enable = true;
	};
	# The home.packages option allows you to install Nix packages into your
	# environment.
	#xsession.windowManager.bspwm={
	#	enable = true;
	#};

	home.packages = with pkgs; [
		

		nix-index
		appflowy
		#resource monitor:
		btop
		#file manager
		ranger
		#resource bar
		polybar
		#image viewer
		feh
		#si no lo pongo no funciona
		sxhkd
		#dmenu
		rofi
		rofi-games
		rofi-power-menu

		#theming for apps
		gnome-themes-extra
		adwaita-icon-theme
		papirus-icon-theme
		#tetrio-plus
		tetrio-desktop
		winetricks
	];

	xdg.configFile."bspwm/bspwmrc".source = lib.mkForce ./modulos/bspwm/bspwmrc;
	xdg.configFile."starship.toml".source = lib.mkForce ./modulos/bspwm/starship.toml;

	# xsession.enable = true;
	xsession.windowManager.bspwm.enable = true;

	# Home Manager is pretty good at managing dotfiles. The primary way to manage
	# plain files is through 'home.file'.
	home.file = {
		".config/YouTube Music/config.json".source = 	config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.dotfiles/home-manager/config.json";
		".config/niri".source = 						config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.dotfiles/modulos/niri";
		".config/fotos".source = 						./modulos/bspwm/fotos;
		".config/polybar/scripts".source =				./modulos/bspwm/polybar-scripts;
		".config/rofi".source = 						./modulos/bspwm/rofi;
		".config/tmuxinator".source =					./modulos/bspwm/sesiones;

		".config/misc-scripts/tmuxinator-ui".source = 	./modulos/bspwm/tmuxinator-ui;
		".config/sxhkd/sxhkdrc".source = 				./modulos/bspwm/sxhkdrc;
		#".config/xsecurelock".source = 					./modulos/bspwm/xsecurelock;

		".config/tmux/tmux.conf".source = 				./modulos/bspwm/tmux.conf;
		".config/polybar/config.ini".source = 			./modulos/bspwm/externo.ini;
		".config/picom/picom.conf".source =				./modulos/bspwm/picom.conf;   
		".config/MangoHud/MangoHud.conf".source =		./modulos/bspwm/MangoHud.conf;
		#"wallpaper.png".source = ./modulos/bspwm/wallpaper.png;



	};

	# Home Manager can also manage your environment variables through
	# 'home.sessionVariables'. These will be explicitly sourced when using a
	# shell provided by Home Manager. If you don't want to manage your shell
	# through Home Manager then you have to manually source 'hm-session-vars.sh'
	# located at either
	#
	#  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
	#
	# or
	#
	#  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
	#
	# or
	#
	#  /etc/profiles/per-user/jeronimo/etc/profile.d/hm-session-vars.sh
	#
	home.sessionVariables = {
		# EDITOR = "emacs";
		MANGOHUD_CONFIGFILE="$HOME/.config/MangoHud/MangoHud.conf";
		#XSECURELOCK_SAVER="$HOME/.config/xsecurelock";
	};

	# Let Home Manager install and manage itself.
	programs.home-manager.enable = true;
}
