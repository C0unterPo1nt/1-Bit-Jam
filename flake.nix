{
  description = "Flake for Godot Project";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {inherit system;};
  in {
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = with pkgs; [
       godotPackages_4_7.godot
       gdscript-formatter
      ];

      nativeBuildInputs = [pkgs.pkg-config];
    };
  };
}
