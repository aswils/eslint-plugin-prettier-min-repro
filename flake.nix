{
  description = "Minimal reproduction of eslint-plugin-prettier issue";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
  flake-utils.lib.eachDefaultSystem (
    system:
    let
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShell = pkgs.mkShell {
        src = [./.];
        nativeBuildInputs =
          with pkgs;
          [
            # Nix editing
            nil
            nixfmt

            # JS
            nodejs_24
            corepack_24
            vscode-langservers-extracted # eslint
          ];
      };
    }
  );
}
