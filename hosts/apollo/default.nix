{
  imports = [
    ./modules/graphics.nix
    ./modules/ollama.nix
    ./hardware-configuration.nix
  ];

  home-manager.users.dylanbt.imports = [
    ./packages/btop.nix
    ./packages/opencode.nix
  ];

  networking.hostName = "apollo";
}
