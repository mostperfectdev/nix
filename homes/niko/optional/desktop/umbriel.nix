{ ... }:
{
  programs.umbriel = {
    enable = true;
    # The system module installs the cached upstream package.
    package = null;

    settings = {
      include = {
        files = [ ];
        optional.files = [ "noctalia.toml" ];
      };

      general = {
        show_cheatsheet = false;
      };

      input = {
        focus = {
          follows_mouse = true;
          follows_mouse_max_scroll = 0.0;
        };

        keyboard = {
          layout = "us";
          options = "compose:ralt";
        };

        touchpad = {
          tap = true;
          natural_scroll = true;
        };

        mouse = {
          accel_profile = "flat";
          sensitivity = 0.0;
        };
      };

      layout = {
        mode = "scrolling";
        gap = 12;
        extent_presets = [
          0.333
          0.5
          0.667
        ];

        scrolling.default_extent_fraction = 0.66667;
      };

      appearance = {
        prefer_no_csd = true;

        border_width = 0;
        outer_border_width = 0;
        corner_radius = 12;

        shadow = {
          enabled = true;
          softness = 30;
          offset_x = 0;
          offset_y = 5;
        };

        blur = {
          enabled = true;
          optimized = true;
          passes = 3;
          radius = 3;
          noise = 0.02;
          brightness = 0.9;
          contrast = 0.9;
          saturation = 1.1;
        };
      };

      colors.shadow = "#00000073";

      window_rule = [
        {
          blur = true;
          blur_optimized = true;
        }
        {
          match.app_id = "^dev\\.noctalia\\.Noctalia(\\.Settings)?$";
          default_floating = true;
          default_floating_size_px = {
            width = 1080;
            height = 920;
          };
        }
        {
          match.app_id = "^dev\\.noctalia\\.UmbrielSharePicker$";
          default_floating = true;
          default_floating_size_px = {
            width = 800;
            height = 600;
          };
        }
        {
          match = {
            app_id = "firefox$";
            title = "^Picture-in-Picture$";
          };
          default_floating = true;
        }
      ];

      layer_rule = [
        {
          match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
          blur = true;
          blur_ignore_alpha = 0.5;
          blur_popups = true;
          blur_optimized = false;
        }
      ];

      keybinds = {
        "Mod+Shift+Slash" = "cheatsheet-toggle";

        "Mod+T" = "spawn ghostty";
        "Mod+E" = "spawn thunar";
        "Mod+Space" = {
          action = "spawn vicinae toggle";
          repeat = false;
        };
        "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
        "Mod+Comma" = "spawn noctalia msg settings-toggle";
        "Mod+L" = {
          action = "spawn noctalia msg session lock";
          repeat = false;
        };

        "Mod+Q" = {
          action = "window-close";
          repeat = false;
        };
        "Mod+O" = {
          action = "overview-toggle";
          repeat = false;
        };

        "Mod+F" = "window-toggle-maximize";
        "Mod+Shift+F" = "window-toggle-fullscreen";
        "Mod+M" = "window-toggle-maximize-to-edges";
        "Mod+Ctrl+F" = "window-toggle-maximize";

        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+R" = "window-cycle-primary-extent-back";
        "Mod+Ctrl+Shift+R" = "window-cycle-secondary-extent";
        "Mod+Ctrl+R" = "window-set-secondary-extent 1.0";

        "Mod+Minus" = "window-modify-primary-extent -0.1";
        "Mod+Equal" = "window-modify-primary-extent 0.1";
        "Mod+Shift+Minus" = "window-modify-secondary-extent -0.1";
        "Mod+Shift+Equal" = "window-modify-secondary-extent 0.1";

        "Mod+C" = "column-center";

        "Mod+Left" = "window-focus-left";
        "Mod+Down" = "window-focus-down";
        "Mod+Up" = "window-focus-up";
        "Mod+Right" = "window-focus-right";
        "Mod+H" = "window-focus-left";
        "Mod+J" = "window-focus-down";
        "Mod+K" = "window-focus-up";

        "Mod+Home" = "column-focus-first";
        "Mod+End" = "column-focus-last";

        "Mod+Ctrl+Left" = "column-move-left";
        "Mod+Ctrl+Down" = "window-move-down";
        "Mod+Ctrl+Up" = "window-move-up";
        "Mod+Ctrl+Right" = "column-move-right";
        "Mod+Ctrl+H" = "column-move-left";
        "Mod+Ctrl+J" = "window-move-down";
        "Mod+Ctrl+K" = "window-move-up";

        "Mod+Ctrl+Home" = "column-move-to-first";
        "Mod+Ctrl+End" = "column-move-to-last";

        "Mod+Tab" = "workspace-next";
        "Alt+Tab" = "workspace-next";
        "Mod+WheelDown" = {
          action = "workspace-next";
          cooldown_ms = 150;
        };
        "Mod+WheelUp" = {
          action = "workspace-previous";
          cooldown_ms = 150;
        };

        "Mod+U" = "workspace-next";
        "Mod+I" = "workspace-previous";
        "Mod+Page_Down" = "workspace-next";
        "Mod+Page_Up" = "workspace-previous";

        "Mod+Ctrl+U" = "column-move-to-workspace-next";
        "Mod+Ctrl+I" = "column-move-to-workspace-previous";
        "Mod+Ctrl+Page_Down" = "column-move-to-workspace-next";
        "Mod+Ctrl+Page_Up" = "column-move-to-workspace-previous";

        "Mod+Shift+U" = "workspace-move-down";
        "Mod+Shift+I" = "workspace-move-up";
        "Mod+Shift+Page_Down" = "workspace-move-down";
        "Mod+Shift+Page_Up" = "workspace-move-up";

        "Mod+Ctrl+WheelDown" = {
          action = "column-move-to-workspace-next";
          cooldown_ms = 150;
        };
        "Mod+Ctrl+WheelUp" = {
          action = "column-move-to-workspace-previous";
          cooldown_ms = 150;
        };

        "Mod+Shift+Left" = "output-focus-left";
        "Mod+Shift+Down" = "output-focus-down";
        "Mod+Shift+Up" = "output-focus-up";
        "Mod+Shift+Right" = "output-focus-right";
        "Mod+Shift+H" = "output-focus-left";
        "Mod+Shift+J" = "output-focus-down";
        "Mod+Shift+K" = "output-focus-up";
        "Mod+Shift+L" = "output-focus-right";

        "Mod+Shift+Ctrl+Left" = "column-move-to-output-left";
        "Mod+Shift+Ctrl+Down" = "column-move-to-output-down";
        "Mod+Shift+Ctrl+Up" = "column-move-to-output-up";
        "Mod+Shift+Ctrl+Right" = "column-move-to-output-right";
        "Mod+Shift+Ctrl+H" = "column-move-to-output-left";
        "Mod+Shift+Ctrl+J" = "column-move-to-output-down";
        "Mod+Shift+Ctrl+K" = "column-move-to-output-up";
        "Mod+Shift+Ctrl+L" = "column-move-to-output-right";

        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";
        "Mod+Ctrl+1" = "column-move-to-workspace 1";
        "Mod+Ctrl+2" = "column-move-to-workspace 2";
        "Mod+Ctrl+3" = "column-move-to-workspace 3";
        "Mod+Ctrl+4" = "column-move-to-workspace 4";
        "Mod+Ctrl+5" = "column-move-to-workspace 5";
        "Mod+Ctrl+6" = "column-move-to-workspace 6";
        "Mod+Ctrl+7" = "column-move-to-workspace 7";
        "Mod+Ctrl+8" = "column-move-to-workspace 8";
        "Mod+Ctrl+9" = "column-move-to-workspace 9";

        "Mod+BracketLeft" = "window-consume-or-expel-left";
        "Mod+BracketRight" = "window-consume-or-expel-right";
        "Mod+Period" = "window-consume-or-expel-right";

        "Mod+Shift+V" = "window-toggle-floating";
        "Mod+Ctrl+V" = "window-focus-switch-floating";
        "Mod+W" = "column-toggle-tabbed";
        "Mod+S" = "scratchpad-toggle";

        "XF86AudioMute" = {
          action = "spawn noctalia msg volume-mute";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86AudioRaiseVolume" = {
          action = "spawn noctalia msg volume-up";
          allow_when_locked = true;
        };
        "XF86AudioLowerVolume" = {
          action = "spawn noctalia msg volume-down";
          allow_when_locked = true;
        };
        "XF86MonBrightnessUp" = {
          action = "spawn noctalia msg brightness-up";
          allow_when_locked = true;
        };
        "XF86MonBrightnessDown" = {
          action = "spawn noctalia msg brightness-down";
          allow_when_locked = true;
        };
        "XF86AudioMicMute" = {
          action = "spawn noctalia msg mic-mute";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86AudioPlay" = {
          action = "spawn noctalia msg media toggle";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86AudioStop" = {
          action = "spawn noctalia msg media stop";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86AudioPrev" = {
          action = "spawn noctalia msg media previous";
          allow_when_locked = true;
        };
        "XF86AudioNext" = {
          action = "spawn noctalia msg media next";
          allow_when_locked = true;
        };

        "Mod+Shift+S" = {
          action = "spawn grim -g \"$(slurp)\" - | wl-copy";
          repeat = false;
        };
        "Print" = {
          action = "spawn noctalia msg screenshot-fullscreen";
          repeat = false;
        };
        "Ctrl+Print" = {
          action = "spawn noctalia msg screenshot-fullscreen all";
          repeat = false;
        };

        "Mod+Escape" = {
          action = "shortcuts-inhibit-toggle";
          allow_when_inhibited = true;
          repeat = false;
        };
        "Mod+Shift+P" = {
          action = "dpms-off";
          repeat = false;
        };

        "Mod+Shift+E" = {
          action = "session-quit skip-confirmation";
          repeat = false;
        };
        "Ctrl+Alt+Delete" = {
          action = "session-quit skip-confirmation";
          repeat = false;
        };
      };
    };
  };
}
