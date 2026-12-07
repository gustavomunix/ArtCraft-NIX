# ArtCraft-NIX

ArtCraft on NixOS via official linux x86_64 tarballs. No flatpak.

> Leia em português: [README.pt-BR.md](README.pt-BR.md)

## Usage

```nix
{
  inputs.artcraft-nix.url = "github:gustavomunix/ArtCraft-NIX";
}
```

On your NixOS system, apply the overlay and the module:

```nix
nixpkgs.overlays = [ inputs.artcraft-nix.overlays.default ];
imports = [ inputs.artcraft-nix.nixosModules.artcraft ];
programs.artcraft.enable = true;
programs.artcraft.apps = [ "photocraft" "vectorcraft" "pdfcraft" ];
```

Edit the list to choose which apps to install. The default installs a small set so you don't download ~2GB at once.

## Available apps

- PhotoCraft. Image editor.
- VectorCraft. Vector illustration.
- FilmCraft. Professional video editing.
- LightCraft. Photo library and RAW development.
- PdfCraft. Read, organize, merge, split and protect PDFs.
- EffectCraft. Motion graphics and visual effects (VFX).
- AniCraft. 2D vector animation.
- DesignCraft. Page layout and desktop publishing.
- FigCraft. Interface design and prototyping.
- TextureCraft. 3D texture painting.
- MaterialCraft. Node-based procedural material authoring.
- SoundCraft. Digital audio workstation (DAW) for recording, editing and mixing.
- WordCraft. Word processor.
- DeckCraft. Slide presentation authoring and playback.
- CADCraft. Computer-aided design and drafting (CAD).
- GridCraft. Spreadsheets and data analysis.
- Craft Anything. Explore how software works and build your own versions.

Extra technical packages, also built: `artcraft`, `artcraft-launcher`, `pdfcraft-cli`, `figcraft-server`.

Out of scope (no stable release): loopcraft, stencilcraft (nightly only), tokencraft, autocraft.

## Updates

The `update` Action runs daily at 06:00 UTC. It calls `releases/latest` for each repo, cross-checks the digest against `SHA256SUMS.txt`, updates `data/apps.json` and commits straight to main. Then it runs `nix flake check --no-build`.

On your system you only run `nix flake update` on the input and `nixos-rebuild switch`. The GitHub `latest` URL can't be used as `src` directly because Nix requires a fixed hash for reproducibility and rollback.

To force a manual check: Actions tab, `update`, `Run workflow`. Or locally: `GITHUB_TOKEN=... python3 scripts/update.py`.
