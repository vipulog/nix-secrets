{inputs, ...}: {
  imports = [(inputs.treefmt-nix + "/flake-module.nix")];

  perSystem.treefmt = {
    programs = {
      alejandra.enable = true;
      deadnix.enable = true;
      shellcheck.enable = true;
      shfmt.enable = true;
      yamlfmt.enable = true;
      mdformat.enable = true;
    };

    settings = {
      excludes = ["secrets/*"];
    };
  };
}
