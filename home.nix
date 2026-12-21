{
  imports = [
    ./packages/btop.nix
    ./packages/discord.nix
    ./packages/fastfetch.nix
    ./packages/fish.nix
    ./packages/gtk.nix
    ./packages/helium.nix
    ./packages/hyprland.nix
    ./packages/kitty.nix
    ./packages/mako.nix
    ./packages/noctalia.nix
    ./packages/nvim.nix
    ./packages/opencode.nix
    ./packages/rofi.nix
    ./packages/waybar.nix
    ./packages/yazi.nix
    ./packages/zathura.nix
  ];

  home.username = "dylanbt";
  home.homeDirectory = "/home/dylanbt";
  home.stateVersion = "26.05";
}
