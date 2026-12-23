{
  description = "Kardelen: a nix flake";
  nixConfig = {
    extra-experimental-features = ["pipe-operators"];
  };
  outputs = inputs @ {
    flake-parts,
    import-tree,
    ...
  }:
    flake-parts.lib.mkFlake {inherit inputs;} (
      import-tree.matchNot ''.*/packages/.*\.nix'' ./modules
    );
  inputs = {
    nixpkgs.url = "https://nixos.org/channels/nixos-unstable/nixexprs.tar.zst";
    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
    import-tree.url = "github:denful/import-tree";
    pkgs-by-name.url = "github:drupol/pkgs-by-name-for-flake-parts";
    nvf.url = "github:notashelf/nvf";
    nvf.inputs.nixpkgs.follows = "nixpkgs";
    nix-darwin.url = "github:nix-darwin/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    jjui-nvim.url = "github:HotThoughts/jjui.nvim";
    jjui-nvim.flake = false;
    diffbandit-nvim.url = "github:CoreyKaylor/diffbandit.nvim";
    diffbandit-nvim.flake = false;
    purple.url = "github:erickochen/purple";
    purple.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/3";
    determinate.inputs.nixpkgs.follows = "nixpkgs";
    determinate.inputs.nix.inputs.flake-parts.follows = "flake-parts";
    determinate.inputs.nix.inputs.nixpkgs.follows = "nixpkgs";
    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";
    rose-pine-zellij.url = "github:rose-pine/zellij";
    rose-pine-zellij.flake = false;
    den.url = "github:denful/den";
    darwin.url = "github:nix-darwin/nix-darwin";
    rose-pine-helix.url = "github:rose-pine/helix";
    rose-pine-helix.flake = false;
    rose-pine-tm-theme.url = "github:rose-pine/tm-theme";
    rose-pine-tm-theme.flake = false;
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";
    # No `follows`: keep upstream's pinned nixpkgs so cache.numtide.com hits.
    llm-agents.url = "github:numtide/llm-agents.nix";
    # nixpkgs lags upstream releases; build from the project's own flake.
    tuxedo.url = "github:webstonehq/tuxedo";
    tuxedo.inputs.nixpkgs.follows = "nixpkgs";
    tuxedo.inputs.flake-parts.follows = "flake-parts";
  };
}
