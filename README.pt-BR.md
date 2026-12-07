# ArtCraft-NIX

ArtCraft no NixOS via tarball oficial linux x86_64. Sem flatpak.

## Uso

```nix
{
  inputs.artcraft-nix.url = "github:gustavomunix/ArtCraft-NIX";
}
```

No seu NixOS, aplique o overlay e o modulo:

```nix
nixpkgs.overlays = [ inputs.artcraft-nix.overlays.default ];
imports = [ inputs.artcraft-nix.nixosModules.artcraft ];
programs.artcraft.enable = true;
programs.artcraft.apps = [ "photocraft" "vectorcraft" "pdfcraft" ];
```

Troque a lista para escolher quais instalar. O default instala pouco para nao baixar ~2GB de uma vez.

## Apps disponiveis

- PhotoCraft. Editor de imagens.
- VectorCraft. Ilustração vetorial.
- FilmCraft. Edição de vídeo profissional.
- LightCraft. Biblioteca de fotos e revelação de arquivos RAW.
- PdfCraft. Ferramenta para ler, organizar, combinar, dividir e proteger PDFs.
- EffectCraft. Motion graphics e efeitos visuais (VFX).
- AniCraft. Animação vetorial 2D.
- DesignCraft. Diagramação de páginas e editoração eletrônica.
- FigCraft. Design de interfaces e prototipagem.
- TextureCraft. Pintura de texturas 3D.
- MaterialCraft. Criação de materiais procedurais baseados em nós.
- SoundCraft. Estação de trabalho de áudio digital (DAW) para gravação, edição e mixagem.
- WordCraft. Processador de textos.
- DeckCraft. Criação e exibição de apresentações de slides.
- CADCraft. Desenho e projeto assistido por computador (CAD).
- GridCraft. Planilhas eletrônicas e análise de dados.
- Craft Anything. Ferramenta para explorar como softwares funcionam e construir suas próprias versões.

Extras tecnicos, tambem buildados: `artcraft`, `artcraft-launcher`, `pdfcraft-cli`, `figcraft-server`.

Sem stable e fora do escopo: loopcraft, stencilcraft (só nightly), tokencraft, autocraft.

## Updates

A Action `update` roda todo dia às 06:00 UTC. Ela chama `releases/latest` de cada repo, confere o digest com o `SHA256SUMS.txt`, atualiza `data/apps.json` e commita direto na main. Depois ela roda `nix flake check --no-build`.

No seu sistema voce so roda `nix flake update` no input e `nixos-rebuild switch`. O `latest` do GitHub nao serve como `src` direto porque o Nix exige hash fixo para reproduzir e dar rollback.

Para forcar uma checagem manual: aba Actions, `update`, `Run workflow`. Ou local: `GITHUB_TOKEN=... python3 scripts/update.py`.
