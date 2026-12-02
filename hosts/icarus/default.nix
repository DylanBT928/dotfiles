{
  imports = [
    ./modules/boot.nix
    ./modules/ollama.nix
    ./hardware-configuration.nix
  ];

  home-manager.users.dylanbt.imports = [
    ./packages/opencode.nix
  ];

  networking.hostName = "icarus";
}
