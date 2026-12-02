{
  pkgs,
  ...
}:

{
  services.ollama = {
    package = pkgs.ollama-cpu;
    loadModels = [
      "qwen3.5:4b"
    ];
  };
}
