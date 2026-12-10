{ ... }:

{
  programs.plasma.workspace = {
    colorScheme = "BreezeDark";
    iconTheme = "breeze-dark";
    theme = "default";
    widgetStyle = "Breeze";
    cursor.theme = "breeze_cursors";
    splashScreen.theme = "None";
    windowDecorations = {
      library = "org.kde.kwin.aurorae";
      theme = "kwin4_decoration_qml_plastik";
    };
  };
}