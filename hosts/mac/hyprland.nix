{ config, pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "hyprlang";
    settings = {
      "$mod" = "ALT";
      "$terminal" = "ghostty";
      "$browser" = "brave";
      "$menu" = "wofi-run todoist todoist-menu";
      "$applauncher" = "wofi-run applauncher wofi --show drun";
      "$scriptmenu" = "wofi-run scripts script-menu";

      monitor = [
        "eDP-1,preferred,0x0,1.25"
        ",preferred,auto,1"
      ];

      cursor = {
        no_hardware_cursors = true;
        enable_hyprcursor = false;
      };

      env = [
        "XCURSOR_THEME,Bibata-Modern-Classic"
        "XCURSOR_SIZE,24"
        "HYPRCURSOR_THEME,Bibata-Modern-Classic"
        "HYPRCURSOR_SIZE,24"
      ];

      exec-once = [
        "hyprctl setcursor Bibata-Modern-Classic 24"
        "uwsm app -- hyprpaper"
        "uwsm app -- mako"
        "uwsm app ags run"
      ];

      general = {
        gaps_in = 5;
        gaps_out = 10;
        border_size = 2;
        layout = "dwindle";
      };

      decoration = {
        rounding = 10;
      };

      input = {
        kb_layout = "us";
        follow_mouse = 1;
        touchpad = {
          natural_scroll = true;
        };
      };

      bind = [
        "$mod, T,     exec, $terminal"
        "$mod, B,     exec, $browser"
        "$mod, O,     exec, $terminal -e opencode"
        "$mod, Q,     killactive"
        "$mod, M,     exit"
        "$mod, V,     togglefloating"
        "$mod, Space, exec, $applauncher"
        "$mod SHIFT, Space, exec, $menu"
        "CONTROL SHIFT, T,     exec, $menu"
        "$mod CONTROL, Space, exec, $scriptmenu"
        
        ## MOVEMENT
        "$mod, F,     fullscreen"
        "$mod, J,     moveFocus, down"
        "$mod, K,     moveFocus, up"
        "$mod, H,     moveFocus, left"
        "$mod, L,     moveFocus, right"
        "$mod, Tab,   cyclenext"
        "$mod SHIFT, Tab, cyclenext, prev"
        "$mod, 1,     workspace, 1"
        "$mod, 2,     workspace, 2"
        "$mod, 3,     workspace, 3"
        "$mod, 4,     workspace, 4"
        "$mod, 5,     workspace, 5"
        "$mod, 6,     workspace, 6"
        "$mod, 7,     workspace, 7"
        "$mod, 8,     workspace, 8"
        "$mod, 9,     workspace, 9"
        "$mod, 0,     workspace, 10"
        "$mod SHIFT, 1, movetoworkspace, 1"
        "$mod SHIFT, 2, movetoworkspace, 2"
        "$mod SHIFT, 3, movetoworkspace, 3"
        "$mod SHIFT, 4, movetoworkspace, 4"
        "$mod SHIFT, 5, movetoworkspace, 5"
        "$mod SHIFT, 6, movetoworkspace, 6"
        "$mod SHIFT, 7, movetoworkspace, 7"
        "$mod SHIFT, 8, movetoworkspace, 8"
        "$mod SHIFT, 9, movetoworkspace, 9"
        "$mod SHIFT, 0, movetoworkspace, 10"
         
        ## AUDIO
        ", XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
        ", XF86AudioRaiseVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"
        ", XF86AudioMute,        exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"

        ## DICTATION
        ", F5,                   exec, dictate-toggle"
      ];

      binde = [
        ", XF86MonBrightnessUp,   exec, brightnessctl set 5%+"
        ", XF86MonBrightnessDown, exec, brightnessctl set 5%-"
      ];
      
      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];
    };
  };

  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || ${pkgs.hyprlock}/bin/hyprlock";
        before_sleep_cmd = "loginctl lock-session";
        after_sleep_cmd = "hyprctl dispatch dpms on";
      };
      listener = [
        {
          timeout = 300;
          on-timeout = "grep -sq 1 /sys/class/power_supply/*/online || ${pkgs.hyprlock}/bin/hyprlock";
        }
        {
          timeout = 330;
          on-timeout = "grep -sq 1 /sys/class/power_supply/*/online || hyprctl dispatch dpms off";
          on-resume = "hyprctl dispatch dpms on";
        }
        {
          timeout = 600;
          on-timeout = "grep -sq 1 /sys/class/power_supply/*/online || systemctl suspend";
        }
      ];
    };
  };
}
