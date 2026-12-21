{
  programs.noctalia = {
    enable = true;
    settings = {
      shell.font_family = "FiraCode Nerd Font";
      bar.default = {
        start = [
          "workspaces"
        ];
        center = [ "clock" ];
        end = [
          "cpu"
          "gpu"
          "ram"
          "volume"
          "battery"
        ];
        widget_spacing = 20;
        margin_ends = 0;
        margin_edge = 0;
        radius = 0;
        concave_edge_corners = false;
        shadow = false;
        font_family = "FiraCode Nerd Font";
        font_weight = 400;
      };
      widget.clock = {
        format = "{:%A %b %d | %I:%M:%S %p}";
        actions.left = "panel-open control-center home";
      };
      widget.cpu = {
        type = "sysmon";
        stat = "cpu_usage";
        visualization = "none";
        show_glyph = false;
        custom_label = "CPU:";
        actions.left = "panel-open control-center system";
      };
      widget.gpu = {
        type = "sysmon";
        stat = "gpu_usage";
        visualization = "none";
        show_glyph = false;
        custom_label = "GPU:";
        actions.left = "panel-open control-center system";
      };
      widget.ram = {
        type = "sysmon";
        stat = "ram_used";
        visualization = "none";
        show_glyph = false;
        custom_label = "RAM:";
        actions.left = "panel-open control-center system";
      };
      widget.volume = {
        show_glyph = false;
        custom_label = "VOL: ";
        actions.left = "panel-open control-center audio";
      };
      widget.battery = {
        show_glyph = false;
        custom_label = "BAT: ";
        actions.left = "panel-open control-center power";
      };
      control_center = {
        show_shortcut_labels = false;
        shortcuts = [
          { type = "wifi"; }
          { type = "bluetooth"; }
          { type = "nightlight"; }
          { type = "notification"; }
          { type = "clipboard"; }
          { type = "power_profile"; }
        ];
      };
      location = {
        auto_locate = false;
        address = "Westminster, California";
      };
      weather.unit = "imperial";
      theme = {
        mode = "dark";
        source = "community";
        community_palette = "Koneko";
      };
      wallpaper = {
        enabled = true;
        directory = "/etc/nixos/assets";
        default.path = "/etc/nixos/assets/ascii-landscape.png";
      };
    };
  };
}
