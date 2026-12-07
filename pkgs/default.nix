{ pkgs }:
let
  apps = (builtins.fromJSON (builtins.readFile ../data/apps.json)).packages;
  mkApp = pkgs.callPackage ./mkCraftApp.nix { };
in
builtins.mapAttrs (name: meta: mkApp {
  pname = name;
  inherit (meta) version url hash gui;
  description = meta.description or "ArtCraft ${name} via tarball";
}) apps
