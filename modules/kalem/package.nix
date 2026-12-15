{ inputs, pkgs, ... }:
{
	perSystem = { pkgs, ... }: {
		packages.kalem = (inputs.nvf.lib.neovimConfiguration {
			inherit pkgs;
			modules = [ (inputs.import-tree ./_modules) ];
		}).neovim;
	};
}
