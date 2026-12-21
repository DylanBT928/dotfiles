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
      layout.gap = 5;
      keybinds = {
        "Mod" = "spawn noctalia msg panel-toggle launcher";
        "Mod+Q" = "window-close";
        "Mod+B" = "spawn helium";
        "Mod+D" = "spawn kitty";
      };
    };
  };
}
