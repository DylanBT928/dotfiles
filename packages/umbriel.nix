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

  resizeByDirection = pkgs.writeShellScript "umbriel-resize-direction" ''
    set -e
    direction=$1
    case "$direction" in
      left)  edge=width-left;  opposite=width-right ;;
      right) edge=width-right; opposite=width-left ;;
      up)    edge=height-up;   opposite=height-down ;;
      down)  edge=height-down; opposite=height-up ;;
      *) exit 2 ;;
    esac
    windows=$(umbriel windows --json)
    workspaces=$(umbriel workspaces --json)
    delta=$(printf '%s\n' "$windows" | ${lib.getExe pkgs.jq} -r \
      --arg direction "$direction" --argjson workspaces "$workspaces" '
      def overlaps(a; b; c; d): a < d and c < b;
      (first(.[] | select(.active and .visible)) // empty) as $tile
      | if $tile.floating or $tile.fullscreen then "+0.02"
        elif ($tile.scratchpad == "magic" or any($workspaces[];
          .id == $tile.workspace and .layout == "dwindle"
        )) then
          if any(.[];
            .id != $tile.id and .visible and (.floating or .minimized | not)
            and .output == $tile.output and .workspace == $tile.workspace
            and .scratchpad == $tile.scratchpad
            and (
              if $direction == "left" or $direction == "right" then
                overlaps(.y; .y + .h; $tile.y; $tile.y + $tile.h)
                and (if $direction == "left" then .x + .w <= $tile.x
                     else .x >= $tile.x + $tile.w end)
              else
                overlaps(.x; .x + .w; $tile.x; $tile.x + $tile.w)
                and (if $direction == "up" then .y + .h <= $tile.y
                     else .y >= $tile.y + $tile.h end)
              end
            )
          ) then "+0.02" else "-0.02" end
        else "+0.02" end
    ')
    case "$delta" in
      +0.02) exec umbriel msg "window-modify-$edge" "$delta" ;;
      -0.02) exec umbriel msg "window-modify-$opposite" "$delta" ;;
    esac
  '';

  directionBinds =
    direction: keys:
    lib.mergeAttrsList (
      map (key: {
        "Mod+${key}" = once "window-focus-or-output-${direction}";
        "Mod+Shift+${key}" = once "window-move-or-output-${direction}";
        "Mod+Ctrl+${key}" = "spawn ${resizeByDirection} ${direction}";
      }) keys
    );
  directionalBinds =
    directionBinds "left" [
      "H"
      "Left"
    ]
    // directionBinds "right" [
      "L"
      "Right"
    ]
    // directionBinds "up" [
      "K"
      "Up"
    ]
    // directionBinds "down" [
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
        "Mod+${key}" = once "workspace-switch ${workspace} --create";
        "Mod+Ctrl+${key}" = once "workspace-switch ${workspace} --create --pull";
        "Mod+Shift+${key}" = once "window-move-to-workspace ${workspace} --create";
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
      general = {
        autostart = [ "noctalia" ];
        show_cheatsheet = false;
      };
      input = {
        cursor = {
          theme = "Bibata-Modern-Classic";
          size = 20;
          follows_focus = true;
        };
        focus.follows_mouse = "sloppy";
        mouse = {
          natural_scroll = false;
          scroll_factor = 1.0;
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
        dwindle = {
          preserve_split = true;
          new_toward_cursor = true;
        };
      };
      scratchpad = [
        {
          name = "magic";
          layout.mode = "dwindle";
        }
      ];
      workspaces.cross_output_switch = "focus";
      output = lib.genAttrs [ "eDP-1" "DP-1" "HDMI-A-1" ] (name: {
        mode =
          {
            "eDP-1" = "1920x1200@60";
            "DP-1" = "1920x1080@180";
            "HDMI-A-1" = "1920x1080@75";
          }
          .${name};
        workspaces = "global";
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
          "Mod+F" = once "window-toggle-maximize";
          "Mod+Shift+F" = once "window-toggle-fullscreen";
          "Mod+Ctrl+F" = once "window-toggle-windowed-fullscreen";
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
