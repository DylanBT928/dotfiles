{
  programs.dconf.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
  ];
}
