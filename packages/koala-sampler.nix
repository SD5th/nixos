{ lib, pkgs, ... }:

let
  koala = pkgs.stdenv.mkDerivation rec {
    pname = "koala-sampler";
    version = "2.0.35-2";

    src = pkgs.fetchurl {
      url = "https://cdn.koalasampler.com/builds/koala-linux-x86_64-${version}-c57777e.zip";
      hash = "sha256-3begJYp6IHEtA06E1YowGL93Uroq3Gy6EquFbaoXTl8=";
    };

    nativeBuildInputs = with pkgs; [
      autoPatchelfHook
      makeWrapper
      unzip
      wrapGAppsHook3
    ];

    buildInputs = with pkgs; [
      alsa-lib
      glib
      gsettings-desktop-schemas
      gtk3
      libglvnd
      libpng
      libx11
      libxcb
      libxkbcommon
      openssl
      pipewire.jack
      stdenv.cc.cc
      wayland
    ];

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/lib/koala-sampler" "$out/bin" "$out/share/applications"
      cp -r bin data share readme-linux.txt "$out/lib/koala-sampler/"
      makeWrapper "$out/lib/koala-sampler/bin/Koala" "$out/bin/koala"

      substitute "$out/lib/koala-sampler/share/com.elf_audio.Koala.desktop" \
        "$out/share/applications/com.elf_audio.Koala.desktop" \
        --replace-fail '@KOALA_EXEC@' "$out/bin/koala"
      install -Dm644 "$out/lib/koala-sampler/share/com.elf_audio.Koala.png" \
        "$out/share/icons/hicolor/512x512/apps/com.elf_audio.Koala.png"

      runHook postInstall
    '';

    preFixup = ''
      addAutoPatchelfSearchPath "$out/lib/koala-sampler/bin"
    '';

    meta = {
      description = "Sampler and beatmaking workstation";
      homepage = "https://www.koalasampler.com/";
      license = lib.licenses.unfree;
      platforms = [ "x86_64-linux" ];
      mainProgram = "koala";
    };
  };
in
{
  home.packages = [ koala ];

  xdg.dataFile."Koala/packs/Basics-17.kpk".source =
    "${koala}/lib/koala-sampler/data/packs/Basics-17.kpk";
}
