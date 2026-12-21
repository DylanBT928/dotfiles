{ inputs, ... }:

{
  imports = [ inputs.umbriel.nixosModules.default ];

  services.xserver.enable = false;
  services.libinput.enable = true;
  services.displayManager.ly.enable = true;
  programs.hyprland.enable = true;
  programs.umbriel.enable = true;
}
