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
            run = "${pkgs.neovim}/bin/nvim -- %s";
            block = true;
            for = "unix";
          }
        ];
        pdf = [
          {
            run = "zathura -- %s";
            orphan = true;
          }
        ];
        mpv = [
          {
            run = "mpv -- %s";
            orphan = true;
          }
        ];
      };
      open = {
        prepend_rules = [
          {
            mime = "text/*";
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
