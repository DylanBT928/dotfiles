{
  pkgs,
  ...
}:

{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
    plugins = with pkgs; [
      rofi-calc
      rofi-emoji
    ];
    theme = "gruvbox-dark-soft";
    settings = {
      modes = [
        "drun"
        "calc"
        "emoji"
      ];
      font = "FiraCode Nerd Font";
    };
  };
}
