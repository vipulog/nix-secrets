{
  description = "Development dependencies.";

  inputs = {
    git-hooks-nix = {
      url = "github:cachix/git-hooks.nix";
      flake = false;
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      flake = false;
    };
  };

  outputs = _: {};
}
