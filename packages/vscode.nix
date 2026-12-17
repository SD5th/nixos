{ pkgs, ... }:

{
  home.packages = [
    (pkgs.vscode.overrideAttrs (old: {
      pname = "vscode-wrapped";
      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.makeWrapper ];
      # The default WebKit RUNPATH breaks Copilot's statically linked tgrep.
      # Add it only to the Microsoft authentication library after autoPatchelf.
      appendRunpaths = [ ];
      preFixup = (old.preFixup or "") + ''
        addMsalRunpath() {
          patchelf --add-rpath "${pkgs.webkitgtk_4_1}/lib" \
            "$out/lib/vscode/resources/app/extensions/microsoft-authentication/dist/libmsalruntime.so"
        }
        postFixupHooks+=(addMsalRunpath)
      '';
      postFixup = (old.postFixup or "") + ''
        # Copilot loads OpenSSL dynamically and cannot find it on NixOS.
        wrapProgram $out/bin/code \
          --prefix LD_LIBRARY_PATH : "${pkgs.lib.makeLibraryPath [ pkgs.openssl ]}"
      '';
    }))
  ];
}
