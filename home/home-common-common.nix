{
	inputs,
	lib,
	config,
	pkgs,
	...
}: {
	imports = [
		./programs/alacritty.nix # (rust btw)
		./programs/anyrun.nix    # (rust btw)
		./programs/fish.nix      # (rust btw)
		./programs/libreoffice.nix
		#./programs/yazi.nix      # (rust btw)
	];

	services.kdeconnect = {
		enable = true;
		# indicator = true;
	};

	programs = {
		# IMPORTANT!!!
		# - DO NOT `.enable` programs that have dotfiles symlinks
		# IMPORTANT!!!

		git = {
			enable = true;
			#extraConfig = {
			#	credential.helper = "${
			#		pkgs.git.override { withLibsecret = true; }
			#	}/bin/git-credential-libsecret";
			#};
			signing.format = null; # adopt new behaviour from 25.05
		};
		zsh = { # only for rare tests
			enable = true;
			dotDir = "${config.xdg.configHome}/zsh"; # adopt new behaviour from 26.05
		};
		#fish = {}; # -> ./programs/fish.nix   # (rust btw)
		#alacritty = {}; # -> ./programs/alacritty.nix   # (rust btw)
		firefox = {
			enable = true;
			configPath = "${config.xdg.configHome}/mozilla/firefox"; # adopt new behaviour from 26.05
		};
		btop = {
			enable = true;
			package = pkgs.btop-rocm; # enable gpu support (for amd duh)
			settings = {
				vim_keys = true;
				color_theme = "gruvbox_dark_v2";
				theme_background = false;
				proc_sorting = "memory";
				proc_per_core = true;
				update_ms = 100;
				#proc_tree = true;
			};
		};
		jq.enable = true; # TODO: remove?
		ripgrep.enable = true; # (rust btw)
		direnv = {
			enable = true;
			#enableFishIntegration = true; # it's by default
		};
		#nix-index = { # for `command-not-found`?
		#	enable = true;
		#	enableFishIntegration = true;
		#};
		yazi = { # (rust btw)
			enable = true;
			shellWrapperName = "y"; # adopt new behaviour from 26.05
		};
		yt-dlp.enable = true;
		#texlive = {
		#	enable = true;
		#	packageSet = pkgs.texliveFull;
		#};
		obs-studio.enable = true;
		#anyrun = {}; # -> ./programs/anyrun.nix   # (rust btw)
		skim.enable = true; # (rust btw)
		fd = { # (rust btw)
			enable = true;
			hidden = true; # search hidden files and directories
		};
		bottom = { # (rust btw)
			enable = true;
			#settings = {};
		};
		fastfetch.enable = true;
		eza = { # (rust btw)
			enable = true;
			enableFishIntegration = true;
			icons = "auto";
			extraOptions = [
				"--group-directories-first"
			];
		};
		#mangohud.enable = true;
		bat.enable = true;
		lf.enable = true;
		##opencode = { ... }; # -> opencode.nix
		jujutsu = { # JJ (rust btw)
			enable = true;
			settings = {
				# TODO?: show both status and my log / non pushed log?
				ui.default-command = ["status"];
				# ui.default-command = ["log" "-T" "my_log"];
				# revsets.log = "all()";
				# ui.default-command = ["log"  "-r"  "all()"];
				user.name = "dmyTRUEk";
				user.email = "25669613+dmyTRUEk@users.noreply.github.com";
				# src: https://github.com/jj-vcs/jj/blob/main/cli/src/config/templates.toml , https://docs.jj-vcs.dev/latest/templates/
				merge-tools.nvim = {
					program = "nvim";
					edit-args = ["-d" "$left" "$right"];
					edit-invocation-mode = "file-by-file";
				};
				template-aliases.my_log = ''
					separate(' ',
						change_id.shortest(6),
						commit_timestamp(self).format("%Y-%m-%d %H:%M:%S"),
						commit_id.shortest(7),
						bookmarks,
						tags,
						coalesce(
							description.first_line(),
							label(
								"my_no_desc_color",
								if(!self.root(),
									if(!empty, "", "(empty) ") ++ "(no description)",
									"(root)"
								)
							)
						),
					)
				'';
				colors.my_no_desc_color = "bright black";
			};
		};
	};

	home.packages = with pkgs; [ # PKGS
		# INFO:
		lshw # ls hardware
		mesa-demos # gpu info (aka/for? glxinfo)
		vulkan-tools # for vulkaninfo, gpu info
		wev # wayland event viewer
		wayland-utils
		amdgpu_top

		# "LIBS":
		wl-clipboard # for wl-copy for cc in yazi
		#libnotify # for notify-send

		# CLI:
		tree
		killall
		dua # disk usage (rust btw)
		hyperfine # (rust btw)
		tokei # (rust btw)
		zip
		unzip
		p7zip
		unrar
		ffmpeg
		nix-tree
		nvd
		#curlftpfs
		#wtype
		#(wtype.overrideAttrs (oldAttrs: {
		#	src = fetchFromGitHub {
		#		owner = "atx";
		#		repo = "wtype";
		#		rev = "55fc0bb1a650a531b1a2064359f6bcb8d6fdfc8b";
		#		hash = "sha256-zsddZiot8Zz/RMM0pVfODKgS1Pd4+1lErZyndlFWePM=";
		#	};
		#}))
		rsync
		rink
		inputs.git-auto-sync.packages.${pkgs.system}.default
		teamtype

		# CLI fun:
		fortune
		#cowsay
		#lolcat -> ur0/lolcat (rust btw)
		cmatrix
		#cbonsai

		# GUI+CLI:
		imagemagick
		#ventoy

		# GUI:
		kitty
		telegram-desktop
		swayimg
		##krita # -> krita.nix
		##gnome-boxes # -> gnome-boxes.nix
		##libreoffice-fresh # -> libreoffice.nix
		zathura
		##kdePackages.kdenlive # -> kdenlive.nix
		vlc
		transmission_4-gtk
		zoom-us
		discord
		kdePackages.gwenview
		#helvum
		##audacity # -> audacity.nix
		#amberol # gnome music player
		element-desktop
		##inkscape # -> inkscape.nix
		godot
		#zulip
		#kdePackages.cantor
		inputs.peeky.packages.${stdenv.hostPlatform.system}.default
		#kdePackages.korganizer # TODO: show events from google calendar?
		#kdePackages.plasma-browser-integration # for kdeconnect # TODO?

		# LANGS/DEV/PROGRAMMING:
		rustup # rust btw
		#cargo-cross # rust btw
		(python3.withPackages (python-pkgs: with python-pkgs; [
			i3ipc # for ANWS
			numpy
			matplotlib
			pipe
			scipy
			#jupyter # jupyterlab
		]))
		##texliveFull # -> latex.nix
		gcc
		##lean4 # -> lean4.nix
		##android-studio # -> android-studio.nix
		#android-tools # for `adb`
		##julia # -> julia.nix
		typst # (rust btw)
		##haskell # -> haskell.nix
		tree-sitter # for tree-sitter in neovim
		#luajitPackages.tree-sitter-cli

		# LSPs:
		lua-language-server # lua
		pyright # python
		#ruff-lsp # python # TODO: setup it for lints, cs it's fast (rust btw)
		tinymist # typst # (rust btw)

		# GAMES:
		#luanti

		# CURSORS:
		#vimix-cursors
		#vimix-cursor-theme
		# TODO: kde/breeze cursor

		# LIBS:

		# FONTS: MUST BE IN CONF!!!
	];

	home.sessionPath = [
		"$HOME/.cargo/bin"
	];

	xdg = {
		enable = true;
		mimeApps = {
			enable = true;
			associations.added = {
				"x-scheme-handler/tg" = "org.telegram.desktop.desktop";
				"application/pdf" = "org.pwmt.zathura.desktop";
			};
			defaultApplications = {
				"text/html" = "firefox.desktop";
				"x-scheme-handler/http" = "firefox.desktop";
				"x-scheme-handler/https" = "firefox.desktop";
				"x-scheme-handler/about" = "firefox.desktop";
				"x-scheme-handler/unknown" = "firefox.desktop";
				#
				"x-scheme-handler/tg" = [ "org.telegram.desktop.desktop" ];
			};
		};
	};

	# This value determines the NixOS release from which the default
	# settings for stateful data, like file locations and database versions
	# on your system were taken. It‘s perfectly fine and recommended to leave
	# this value at the release version of the first install of this system.
	# Before changing this value read the documentation for this option
	# (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
	# https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
	# https://wiki.nixos.org/wiki/FAQ/When_do_I_update_stateVersion
	##home.stateVersion = "XX.XX"; # Did you read the comment? # specified in `-knight` & `-psyche` & `-wiredg`
}
