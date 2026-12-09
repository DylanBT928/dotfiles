{
  pkgs,
  ...
}:

{
  services.ollama = {
    package = pkgs.ollama-cpu; # switch to ollama-cuda if needed
    loadModels = [
      "qwen3.5:4b"
    ];
  };
}
