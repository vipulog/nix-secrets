{
  description = "vipulog's nix configuration secrets.";

  outputs = inputs @ {flake-parts, ...}: (
    flake-parts.lib.mkFlake {inherit inputs;} (inputs.import-tree ./modules)
  );

  inputs = {
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    import-tree.url = "github:denful/import-tree";

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    git-hooks-nix = {
      url = "github:cachix/git-hooks.nix";
      flake = false;
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      flake = false;
    };
  };
}
