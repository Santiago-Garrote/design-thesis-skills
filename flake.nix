{
  description = "Thesis skills: the tools to develop and check this repository";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        # What `just ci` runs, here and in CI. A thesis's own environment is runtime/flake.nix.
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            just # the checks (justfile, just/)
            python3 # ai/tools/ in the project `just project::check` sets up
            git # setup.sh starts the project's history
            shellcheck # just/shell.just
            ruff # just/python.just
          ];
          # The repository's git hooks (.githooks/), wired in whenever the shell loads.
          shellHook = ''
            git config core.hooksPath .githooks
          '';
        };
      }
    );
}
