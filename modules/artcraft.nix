{ config, lib, pkgs, ... }:
let
  cfg = config.programs.artcraft;
in
{
  options.programs.artcraft = {
    enable = lib.mkEnableOption "ArtCraft via tarball";
    apps = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ "photocraft" "pdfcraft" "vectorcraft" ];
      description = "Quais apps instalar. Veja o README para a lista completa.";
      example = [ "photocraft" "vectorcraft" "lightcraft" "pdfcraft" "designcraft" "figcraft" "soundcraft" "wordcraft" "deckcraft" "gridcraft" "craft-anything" ];
    };
  };
  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = pkgs ? artcraft;
        message = "programs.artcraft precisa do overlay artcraft. Adicione inputs.artcraft-nix.overlays.default ao nixpkgs.overlays.";
      }
    ];
    environment.systemPackages = map
      (n: pkgs.artcraft.${n} or (throw "programs.artcraft.apps: app desconhecida '${n}'. Veja o README."))
      cfg.apps;
  };
}
