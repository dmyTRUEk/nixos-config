{ pkgs, inputs, ... }: {
	home.packages = with pkgs; [
		cbqn
		tree-sitter-grammars.tree-sitter-bqn
		#inputs.bqnlsp.packages.${system}.lsp
	];
}
