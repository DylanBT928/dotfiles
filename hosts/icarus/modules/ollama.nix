{
  pkgs,
  ...
}:

{
  services.ollama = {
    package = pkgs.ollama-cpu;
    loadModels = [
      "qwen2.5-coder:7b"
    ];
  };
}
