{
  programs.noctalia = {
    enable = true;
    settings = {
      shell = {
        screenshot = {
          freeze_screen = true;
          save_to_file = true;
          directory = "~/Pictures/Screenshots";
          filename_pattern = "screenshot_%Y-%m-%d_%H-%M-%S";
          append_mode_suffix = false;
          format = "png";
        };
        font_family = "FiraCode Nerd Font";
        avatar_path = "/etc/nixos/assets/kitty.png";
        circular_avatar = false;
        time_format = "{:%-I:%M %p}";
        screen_time_enabled = false;
        panel = {
          launcher_placement = "attached";
          clipboard_placement = "attached";
        };
        launcher = {
          layout = "simple";
          categories = false;
          app_grid = true;
        };
      };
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
          "notifications"
        ];
        thickness = 20;
        widget_spacing = 20;
        margin_ends = 0;
        margin_edge = 0;
        radius = 0;
        concave_edge_corners = false;
        shadow = false;
        font_family = "FiraCode Nerd Font";
        font_weight = 400;
      };
      widget.workspaces = {
        style = "minimal";
        focused_color = "primary";
        focused_output_only = true;
        occupied_color = "on_surface";
        empty_color = "on_surface";
        hide_when_empty = true;
        change_color_on_hover = false;
      };
      widget.clock = {
        format = "{:%A %b %d | %I:%M:%S %p}";
        actions.left = "panel-toggle control-center home";
      };
      widget.cpu = {
        type = "sysmon";
        stat = "cpu_usage";
        visualization = "none";
        show_glyph = false;
        custom_label = "CPU:";
        actions.left = "panel-toggle control-center system";
      };
      widget.gpu = {
        type = "sysmon";
        stat = "gpu_usage";
        visualization = "none";
        show_glyph = false;
        custom_label = "GPU:";
        actions.left = "panel-toggle control-center system";
      };
      widget.ram = {
        type = "sysmon";
        stat = "ram_used";
        visualization = "none";
        show_glyph = false;
        custom_label = "RAM:";
        actions.left = "panel-toggle control-center system";
      };
      widget.volume = {
        show_glyph = false;
        custom_label = "VOL: ";
        actions.left = "panel-toggle control-center audio";
      };
      widget.battery = {
        show_glyph = false;
        custom_label = "BAT: ";
        actions.left = "panel-toggle control-center power";
      };
      widget.notifications.hide_when_no_unread = true;
      control_center = {
        show_avatar_border = false;
        width = 800;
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
      lockscreen.transition_duration = 1000;
      notification = {
        enable_daemon = true;
        position = "top_right";
      };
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
