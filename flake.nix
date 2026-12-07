{
  description = "ArtCraft no NixOS via tarballs";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
  };
  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];
      perSystem = { pkgs, system, ... }: {
        packages = import ./pkgs { inherit pkgs; };
      };
      flake = {
        overlays.default = final: prev: {
          artcraft = import ./pkgs { pkgs = final; };
        };
        nixosModules.artcraft = import ./modules/artcraft.nix;
        nixosModules.default = import ./modules/artcraft.nix;
      };
    };
}
