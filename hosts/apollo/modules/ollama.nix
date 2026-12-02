{
  pkgs,
  ...
}:

{
  services.ollama = {
    package = pkgs.ollama-cuda;
    loadModels = [
      "qwen2.5-coder:7b"
    ];
  };
}
