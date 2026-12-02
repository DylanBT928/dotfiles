{
  pkgs,
  ...
}:

{
  services.ollama = {
    package = pkgs.ollama-cuda;
    loadModels = [
      "qwen3.5:4b"
    ];
  };
}
