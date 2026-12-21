{
  inputs,
  ...
}:

{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    package = null;
    settings = {
      general.autostart = [ "noctalia" ];
      layout = {
        mode = "dwindle";
        gap = 5;
      };
      keybinds = {
        "Mod" = "spawn noctalia msg panel-toggle control-center home";
        "Mod+Q" = "window-close";
        "Mod+B" = "spawn helium";
        "Mod+D" = "spawn kitty";
      };
    };
  };
}
