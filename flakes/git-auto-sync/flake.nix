{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		git-auto-sync = {
			url = "github:GitJournal/git-auto-sync";
			flake = false;
		};
	};

	outputs = { nixpkgs, git-auto-sync, ... }:
	let
		system = "x86_64-linux";
		pkgs = nixpkgs.legacyPackages.${system};
	in {
		packages.${system}.default = pkgs.buildGoModule {
			pname = "git-auto-sync";
			version = "unstable";
			src = git-auto-sync;
			vendorHash = "sha256-I4yikrbxc2QodjJ5eGQfhi7QTLZOlnqgqIRDHSQMaGw=";
			subPackages = [ "." ];
			#nativeBuildInputs = [ pkgs.makeWrapper ];
			meta.mainProgram = "git-auto-sync";
			#postInstall = ''
			#	wrapProgram $out/bin/git-auto-sync \
			#	--suffix PATH : ${pkgs.lib.makeBinPath [
			#		pkgs.git
			#		#pkgs.openssh   # for "git via ssh"
			#	]}
			#'';
		};
	};
}
