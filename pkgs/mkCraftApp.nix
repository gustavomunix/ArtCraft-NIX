{ stdenvNoCC
, lib
, fetchurl
, autoPatchelfHook
, makeWrapper
, alsa-lib
, at-spi2-atk
, cairo
, cups
, dbus
, expat
, fontconfig
, freetype
, glib
, gtk3
, libGL
, libdrm
, libxkbcommon
, mesa
, nspr
, nss
, pango
, vulkan-loader
, wayland
, xorg
, zlib
}:
{ pname
, version
, url
, hash
, gui ? true
, description ? "ArtCraft ${pname} via tarball"
}:
stdenvNoCC.mkDerivation {
  inherit pname version;
  src = fetchurl { inherit url hash; };

  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];

  buildInputs = [
    alsa-lib
    at-spi2-atk
    cairo
    cups
    dbus
    expat
    fontconfig
    freetype
    glib
    gtk3
    libGL
    libdrm
    libxkbcommon
    mesa
    nspr
    nss
    pango
    vulkan-loader
    wayland
    xorg.libX11
    xorg.libXcomposite
    xorg.libXcursor
    xorg.libXdamage
    xorg.libXext
    xorg.libXfixes
    xorg.libXi
    xorg.libXrandr
    xorg.libXrender
    xorg.libXtst
    xorg.libxcb
    zlib
  ];

  dontBuild = true;
  dontConfigure = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    if [ -d bin ]; then
      mkdir -p $out/bin
      cp -r bin/* $out/bin/
      chmod +x $out/bin/* || true
    fi
    if [ -d share ]; then
      mkdir -p $out/share
      cp -r share/* $out/share/
    fi
    runHook postInstall
  '';

  postFixup = lib.optionalString gui ''
    for f in $out/bin/*; do
      if [ -x "$f" ] && [ ! -d "$f" ]; then
        wrapProgram "$f" \
          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ vulkan-loader libGL mesa wayland ]}" \
          || true
      fi
    done
  '';

  meta = with lib; {
    inherit description;
    homepage = "https://github.com/storytold/${pname}";
    license = licenses.unfree;
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
