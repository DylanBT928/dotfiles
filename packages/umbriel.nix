{
  inputs,
  lib,
  pkgs,
  ...
}:

let
  once = action: {
    inherit action;
    repeat = false;
  };
  whileLocked = repeat: action: {
    inherit action repeat;
    allow_when_locked = true;
  };

  directionBinds =
    direction: resize: keys:
    lib.mergeAttrsList (
      map (key: {
        "Mod+${key}" = once "window-focus-${direction}";
        "Mod+Shift+${key}" = once "window-move-${direction}";
        "Mod+Ctrl+${key}" = "window-modify-${resize}";
      }) keys
    );
  directionalBinds =
    directionBinds "left" "primary-extent -0.02" [
      "H"
      "Left"
    ]
    // directionBinds "right" "primary-extent +0.02" [
      "L"
      "Right"
    ]
    // directionBinds "up" "secondary-extent -0.02" [
      "K"
      "Up"
    ]
    // directionBinds "down" "secondary-extent +0.02" [
      "J"
      "Down"
    ];
  workspaceBinds = lib.mergeAttrsList (
    lib.genList (
      i:
      let
        workspace = toString (i + 1);
        key = if i == 9 then "0" else workspace;
      in
      {
        "Mod+${key}" = once "workspace-switch --index ${workspace}";
        "Mod+Shift+${key}" = once "window-move-to-workspace --index ${workspace}";
      }
    ) 10
  );
in
{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    package = null;
    settings = {
      general.autostart = [ "noctalia" ];
      input = {
        cursor = {
          theme = "Bibata-Modern-Classic";
          size = 20;
          follows_focus = true;
        };
        focus.follows_mouse = "sloppy";
        mouse = {
          natural_scroll = true;
          scroll_factor = 0.2;
        };
        touchpad = {
          natural_scroll = true;
          scroll_factor = 0.2;
        };
      };
      appearance = {
        border_width = 0;
        outer_border_width = 0;
        corner_radius = 0;
      };
      window_rule = [
        {
          match.is_focused = false;
          opacity = 0.9;
        }
      ];
      layout = {
        mode = "dwindle";
        gap = 5;
        dwindle.new_toward_cursor = true;
      };
      scratchpad = [
        {
          name = "magic";
          layout.mode = "dwindle";
        }
      ];
      output = lib.genAttrs [ "eDP-1" "DP-1" "HDMI-A-1" ] (_: {
        workspaces = "dynamic";
        workspace_axis = "horizontal";
      });
      keybinds =
        directionalBinds
        // workspaceBinds
        // {
          "Mod+Space" = "spawn noctalia msg panel-toggle control-center home";
          "Mod+Slash" = once "spawn noctalia msg panel-toggle launcher";
          "Mod+Delete" = once "spawn noctalia msg panel-toggle session";
          "Mod+Shift+Delete" = once "spawn noctalia msg session shutdown";
          "Mod+Shift+S" = once "spawn noctalia msg screenshot-region";

          "Mod+B" = once "spawn helium";
          "Mod+D" = once "spawn kitty";
          "Mod+E" = once "spawn kitty -e yazi";
          "Mod+N" = once "spawn obsidian";
          "Mod+G" = once "spawn steam";
          "Mod+M" = once "spawn spotify";
          "Mod+T" = once "spawn discord";

          "Mod+Q" = once "window-close";
          "Mod+V" = once "window-toggle-floating";
          "Mod+F" = once "window-toggle-fullscreen";
          "Mod+A" = "scratchpad-toggle magic";
          "Mod+Shift+A" = "window-move-to-scratchpad magic";
          "Mod+WheelUp" = "workspace-next";
          "Mod+WheelDown" = "workspace-previous";

          XF86AudioNext = once "spawn playerctl next";
          XF86AudioPause = once "spawn playerctl play-pause";
          XF86AudioPlay = once "spawn playerctl play-pause";
          XF86AudioPrev = once "spawn playerctl previous";
          XF86AudioRaiseVolume = whileLocked true "spawn wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+";
          XF86AudioLowerVolume = whileLocked true "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
          XF86AudioMute = whileLocked false "spawn wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          XF86AudioMicMute = whileLocked false "spawn wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle && (wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && brightnessctl -d '*micmute*' set 1 || brightnessctl -d '*micmute*' set 0)";
          XF86MonBrightnessUp = whileLocked true "spawn brightnessctl -c backlight -n2 set 5%+";
          XF86MonBrightnessDown = whileLocked true "spawn brightnessctl -c backlight -n2 set 5%-";
        };
    };
  };

  home.packages = with pkgs; [
    bibata-cursors
    brightnessctl
    playerctl
  ];
}
