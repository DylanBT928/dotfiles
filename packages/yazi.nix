{
  pkgs,
  ...
}:

{
  programs.yazi = {
    enable = true;
    settings = {
      opener = {
        edit = [
          {
            run = ''${pkgs.neovim}/bin/nvim "$@"'';
            block = true;
            for = "unix";
          }
        ];
        pdf = [
          {
            run = ''zathura "$@"'';
            orphan = true;
          }
        ];
        mpv = [
          {
            run = ''mpv "$@"'';
            orphan = true;
          }
        ];
      };
      open = {
        prepend_rules = [
          {
            url = "text/*";
            use = "edit";
          }
          {
            mime = "application/pdf";
            use = "pdf";
          }
          {
            mime = "application/epub+zip";
            use = "pdf";
          }
          {
            url = "*.cbz";
            use = "pdf";
          }
          {
            mime = "video/*";
            use = "mpv";
          }
          {
            mime = "image/gif";
            use = "mpv";
          }
          {
            mime = "image/*";
            use = "pdf";
          }
        ];
      };
    };
  };
}
