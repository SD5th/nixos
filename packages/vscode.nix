{ pkgs, ... }:

{
  # Вне KDE/GNOME VS Code не определяет keyring сам ("an OS keyring couldn't
  # be identified"), поэтому backend указывается явно: gnome-keyring из system/desktop.nix.
  home.packages = [
    (pkgs.vscode.override {
      commandLineArgs = "--password-store=gnome-libsecret";
    })
  ];
}
