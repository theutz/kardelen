{
	description = "Kardelen: a nix flake";
	nixConfig = {
		extra-experimental-features = ["pipe-operators"];
	};
	outputs = inputs @ { flake-parts, import-tree, ... }: flake-parts.lib.mkFlake { inherit inputs; } (import-tree ./modules);
	inputs = {
		nixpkgs.url = "https://nixos.org/channels/nixos-unstable/nixexprs.tar.zst";
		flake-parts.url = "github:hercules-ci/flake-parts";
		import-tree.url = "github:denful/import-tree";
	};
}
