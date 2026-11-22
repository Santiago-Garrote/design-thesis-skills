{
  description = "Thesis workflow environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    # The paper library (ai/papers.md): `pax` finds, declares and fetches the papers; `pax-mcp` gives the
    # agents the same library, plus the embedding index. Pinned to release tags, like the papers themselves.
    pax-core.url = "github:pax-project/pax-core/v3.4.0";
    pax-ai.url = "github:pax-project/pax-ai/v0.2.0";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      pax-core,
      pax-ai,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        # This thesis's own tools (LaTeX, a PDF viewer, a reference manager…): a list in project-tools.nix,
        # e.g. `{ pkgs }: with pkgs; [ texlive.combined.scheme-full zathura ]`. That file is the project's:
        # upgrades never touch it. Flakes only see files git tracks, so `git add project-tools.nix` once.
        projectTools = if builtins.pathExists ./project-tools.nix then import ./project-tools.nix { inherit pkgs; } else [ ];
        # pax is built for x86_64-linux only; elsewhere the environment loads without it (ai/papers.md, *Without pax*).
        paxFor = flake: name: pkgs.lib.optional (flake.packages ? ${system}) flake.packages.${system}.${name};
        embedModel = if pax-ai.packages ? ${system} then pax-ai.packages.${system}.nomic-embed-text-model else null;
      in
      {
        # What the workflow itself runs (ai/), plus this thesis's own tools (project-tools.nix).
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            python3 # the AI log hooks, `just check`, `just views`, `just status`
            just # the task runner (justfile)
            git # history: one commit per gate, the ID rule, `just status`
            gh # `just papers-push` / `papers-pull`: the backup of the PDFs on a private GitHub release
            curl # agents download papers the library has no source for
            pandoc # `just export`: the thesis as .docx and .pdf
            typst # `just export`: the PDF engine pandoc uses (much lighter than LaTeX)
            ollama # `just embeddings`: the local embedding server pax-mcp's index needs
          ]
          ++ paxFor pax-core "default" # pax: the paper library (research/papers.nix)
          ++ paxFor pax-ai "pax-mcp" # pax-mcp: the library for the agents, over MCP (.mcp.json)
          ++ projectTools;

          # The embedding model, from pax-ai's flake: `just embeddings` loads it into Ollama without the network.
          PAX_EMBED_MODELFILE = if embedModel == null then "" else "${embedModel}/Modelfile";

          shellHook = ''
            echo "Thesis environment ready. Run 'just' for the commands."
          '';
        };
      }
    );
}
