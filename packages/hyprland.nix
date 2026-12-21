{
  pkgs,
  ...
}:

let
  mainMod = "SUPER";
  terminal = "kitty";
  fileManager = "kitty -e yazi";
  menu = "rofi -show drun";
  calc = "rofi -show calc";
  emoji = "rofi -show emoji";
  browser = "helium";
  music = "spotify";
  discord = "discord";
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    configType = "lua";
    extraConfig = ''
      local mainMod = "${mainMod}"
      local terminal = "${terminal}"
      local fileManager = "${fileManager}"
      local menu = "${menu}"
      local calc = "${calc}"
      local emoji = "${emoji}"
      local browser = "${browser}"
      local music = "${music}"
      local discord = "${discord}"

      -- Monitors
      hl.monitor({ output = "eDP-1", mode = "1920x1200@60", position = "0x0", scale = 1 })
      hl.monitor({ output = "DP-1", mode = "1920x1080@180", position = "1920x0", scale = 1 })
      hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@75", position = "0x0", scale = 1 })

      -- Startup commands
      hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("mako")
        hl.exec_cmd("swaybg -i ${../assets/ascii-landscape.png} -m stretch")
        hl.exec_cmd("brightnessctl --device='*micmute*' set 0")
      end)

      -- Environment
      hl.env("XCURSOR_SIZE", "20")
      hl.env("HYPRCURSOR_SIZE", "20")
      hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
      hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
      hl.env("GTK_THEME", "adw-gtk3-dark")

      -- Appearance, layouts and input
      hl.config({
        general = {
          gaps_in = 5,
          gaps_out = 10,
          border_size = 0,
          ["col.active_border"] = "rgba(ebdbb2ee)",
          ["col.inactive_border"] = "rgba(595959aa)",
          resize_on_border = false,
          allow_tearing = false,
          layout = "dwindle",
        },
        decoration = {
          rounding = 0,
          active_opacity = 1.0,
          inactive_opacity = 0.9,
          shadow = { enabled = false },
          blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
          },
        },
        animations = { enabled = true },
        dwindle = { preserve_split = true },
        master = { new_status = "master" },
        scrolling = { fullscreen_on_one_column = true },
        misc = {
          force_default_wallpaper = 0,
          disable_hyprland_logo = true,
        },
        input = {
          kb_layout = "us",
          kb_variant = "",
          kb_model = "",
          kb_options = "",
          kb_rules = "",
          follow_mouse = 1,
          sensitivity = 0,
          touchpad = {
            natural_scroll = true,
            scroll_factor = 0.2,
          },
        },
      })

      -- Curves
      hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
      hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
      hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
      hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
      hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

      -- Animations
      hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
      hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
      hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
      hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
      hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
      hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
      hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
      hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
      hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
      hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
      hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
      hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
      hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
      hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
      hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
      hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
      hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

      -- Gestures and per-device settings
      hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
      hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })

      -- Application shortcuts
      hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
      hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(terminal))
      hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
      hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
      hl.bind(mainMod .. " + space", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
      hl.bind(mainMod .. " + equal", hl.dsp.exec_cmd(calc))
      hl.bind(mainMod .. " + semicolon", hl.dsp.exec_cmd(emoji))
      hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("obsidian"))
      hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("steam"))
      hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(music))
      hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(discord))
      hl.bind(mainMod .. " + Delete", hl.dsp.exit())
      hl.bind(mainMod .. " + SHIFT + Delete", hl.dsp.exec_cmd("poweroff"))

      -- Window management
      hl.bind(mainMod .. " + Q", hl.dsp.window.close())
      hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
      hl.bind(mainMod .. " + P", hl.dsp.window.pseudo({ action = "toggle" }))
      hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

      local directions = { H = "left", L = "right", K = "up", J = "down" }
      for key, direction in pairs(directions) do
        hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = direction }))
        hl.bind(mainMod .. " + SHIFT + " .. key,
          hl.dsp.window.move({ direction = direction }))
      end

      local arrowDirections = { left = "left", right = "right", up = "up", down = "down" }
      for key, direction in pairs(arrowDirections) do
        hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = direction }))
        hl.bind(mainMod .. " + SHIFT + " .. key,
          hl.dsp.window.move({ direction = direction }))
      end

      -- Workspaces 1 through 10 (key 0 = workspace 10)
      for workspace = 1, 10 do
        local key = tostring(workspace % 10)
        hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = workspace }))
        hl.bind(mainMod .. " + SHIFT + " .. key,
          hl.dsp.window.move({ workspace = workspace }))
      end
      hl.bind(mainMod .. " + A", hl.dsp.workspace.toggle_special("magic"))
      hl.bind(mainMod .. " + SHIFT + A",
        hl.dsp.window.move({ workspace = "special:magic" }))

      hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e+1" }))
      hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e-1" }))

      hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
      hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

      -- Repeating window resizing
      local resizeDirections = {
        H = { -20, 0 }, L = { 20, 0 }, K = { 0, -20 }, J = { 0, 20 },
        left = { -20, 0 }, right = { 20, 0 }, up = { 0, -20 }, down = { 0, 20 },
      }
      for key, amount in pairs(resizeDirections) do
        hl.bind(mainMod .. " + CONTROL + " .. key,
          hl.dsp.window.resize({ x = amount[1], y = amount[2], relative = true }),
          { repeating = true })
      end

      -- Media keys
      hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
      hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
      hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
      hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

      -- Repeating volume and brightness keys; also work while locked
      hl.bind("XF86AudioRaiseVolume",
        hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
        { locked = true, repeating = true })
      hl.bind("XF86AudioLowerVolume",
        hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
        { locked = true, repeating = true })
      hl.bind("XF86MonBrightnessUp",
        hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),
        { locked = true, repeating = true })
      hl.bind("XF86MonBrightnessDown",
        hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),
        { locked = true, repeating = true })

      hl.bind("XF86AudioMute",
        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
        { locked = true })
      hl.bind("XF86AudioMicMute",
        hl.dsp.exec_cmd([[wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle && (wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && brightnessctl -d '*micmute*' set 1 || brightnessctl -d '*micmute*' set 0)]]),
        { locked = true })

      -- Screenshot
      hl.bind(mainMod .. " + SHIFT + S",
        hl.dsp.exec_cmd([[hyprshot --freeze --mode region --output-folder ~/Pictures/Screenshots --filename "screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"]]))

      -- Window rules
      hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })
      hl.window_rule({
        match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
        no_initial_focus = true,
      })
      hl.window_rule({ match = { class = "^(hyprland-run)$" }, float = true })
      hl.window_rule({ match = { class = "^(hyprland-run)$" }, move = { 20, "monitor_h-120" } })
    '';
  };

  home.packages = with pkgs; [
    brightnessctl
    hyprpicker
    hyprshot
    playerctl
    swaybg
  ];

  xdg.portal.config.common.default = "*";
}
