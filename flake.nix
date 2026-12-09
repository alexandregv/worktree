{
  description = "A basic flake with Go devShell";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
  };

  outputs = { nixpkgs, ... }:
    let
      forAllSystems = f: nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed (system: f (import nixpkgs { inherit system; }));
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            gnumake
            pre-commit

            go
            golangci-lint
            gopls
            gotools

            tree-sitter
            tree-sitter-grammars.tree-sitter-go
          ];
        };
      });
    };
}
