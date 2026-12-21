{
  programs.dconf.enable = true;
  services.power-profiles-daemon.enable = true;

  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
  ];
}
