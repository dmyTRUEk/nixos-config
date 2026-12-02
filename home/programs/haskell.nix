{ pkgs, ... }: {
	home.packages = with pkgs; [
		(haskellPackages.ghcWithPackages (haskell-pkgs: with haskell-pkgs; [
			hoogle
			flow # alt syntax for composition operators
			extra # extra fns
			split # split fns
			safe # safe list fns
			combinators # not combinators
			foldl # foldl
			#combinat # enumerating, counting, visualizing, manipulating, etc
			#containers_0_8 # efficient general-purpose implementations of various immutable container types including sets, maps, sequences, trees, and graphs
			#unordered-containers # efficient hashing-based container types: HashMap.Strict, HashSet
			#vector # efficient arrays
			#array_0_5_8_0 # multidimensional arrays
			utility-ht # small helper functions for Lists, Maybes, Tuples, Functions
		]))
		haskell-language-server
	];
}
