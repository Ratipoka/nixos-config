{
    pkgs,
    config,
    lib,
    ...
}:
let
    cfg = config.wayland.windowManager.sway.config;
    mod = cfg.modifier;

    workspaceKeys = [
        "u"
        "i"
        "o"
        "p"
        "y"
        "6"
        "7"
        "8"
        "9"
        "0"
    ];
    workspaceBindings = lib.mergeAttrsList (
        lib.imap1 (n: key: {
            "${mod}+${key}" = "workspace number ${toString n}";
            "${mod}+Shift+${key}" = "move container to workspace number ${toString n}";
        }) workspaceKeys
    );

    screenshot = pkgs.writeShellApplication {
        name = "screenshot";
        runtimeInputs = with pkgs; [
            slurp
            grim
            wl-clipboard
            coreutils
        ];
        text = ''
            dir="$HOME/Screenshots"
            mkdir -p "$dir"
            selection=$(slurp)
            grim -g "$selection" - | tee "$dir/$(date +%Y-%m-%d_%H-%M-%S).png" | wl-copy
        '';
    };
in
{

    home.pointerCursor.enable = true;
    home.pointerCursor = {
        name = "Adwaita";
        package = pkgs.adwaita-icon-theme;
        size = 20;
        sway.enable = true;
    };

    xdg.dataFile."wallpapers/wall_rain.png".source = ../wall_rain.png;

    wayland.windowManager.sway = {
        enable = true;
        package = null; # sway itself comes from programs.sway in NixOS

        config = {
            modifier = "Mod4";
            terminal = "kitty";
            menu = "fuzzel";
            focus.wrapping = "yes"; # sway default; Home Manager would set "no"
            defaultWorkspace = "workspace number 1";

            window = {
                titlebar = false;
                border = 3;
            };
            floating = {
                titlebar = false;
                border = 3;
            };

            output."*".bg = "${config.xdg.dataHome}/wallpapers/wall_rain.png stretch";

            input = {
                "type:touchpad" = {
                    dwt = "enabled";
                    tap = "enabled";
                    natural_scroll = "enabled";
                };
                "type:keyboard" = {
                    xkb_layout = "fr";
                    repeat_delay = "250";
                    repeat_rate = "30";
                };
            };

            bars = [ ]; # waybar is started by programs.waybar below

            keybindings = workspaceBindings // {
                # Basics
                "${mod}+Return" = "exec ${cfg.terminal}";
                "${mod}+d" = "kill";
                "${mod}+c" = "exec ${cfg.menu}";
                "${mod}+Shift+c" = "reload";
                "${mod}+Shift+e" =
                    "exec swaynag -t warning -m 'You pressed the exit shortcut. Do you really want to exit sway? This will end your Wayland session.' -B 'Yes, exit sway' 'swaymsg exit'";
                "${mod}+b" = "exec swaylock";
                "${mod}+g" = "exec systemctl suspend";

                # Focus and move
                "${mod}+${cfg.left}" = "focus left";
                "${mod}+${cfg.down}" = "focus down";
                "${mod}+${cfg.up}" = "focus up";
                "${mod}+${cfg.right}" = "focus right";
                "${mod}+Shift+${cfg.left}" = "move left";
                "${mod}+Shift+${cfg.down}" = "move down";
                "${mod}+Shift+${cfg.up}" = "move up";
                "${mod}+Shift+${cfg.right}" = "move right";

                # Layout
                "${mod}+n" = "splitv";
                "${mod}+comma" = "layout toggle split";
                "${mod}+semicolon" = "layout tabbed";
                "${mod}+m" = "split none";
                "${mod}+e" = "layout toggle split";
                "${mod}+f" = "fullscreen";
                "${mod}+space" = "floating toggle";
                "${mod}+x" = "focus parent";
                "${mod}+r" = "mode resize";

                # Media keys (--locked: also work on the lock screen)
                "--locked XF86AudioMute" = "exec pactl set-sink-mute \\@DEFAULT_SINK@ toggle";
                "--locked XF86AudioLowerVolume" = "exec pactl set-sink-volume \\@DEFAULT_SINK@ -5%";
                "--locked XF86AudioRaiseVolume" = "exec pactl set-sink-volume \\@DEFAULT_SINK@ +5%";
                "--locked XF86AudioMicMute" = "exec pactl set-source-mute \\@DEFAULT_SOURCE@ toggle";
                "--locked XF86MonBrightnessDown" = "exec brightnessctl set 5%-";
                "--locked XF86MonBrightnessUp" = "exec brightnessctl set 5%+";
                "${mod}+s" = "exec ${lib.getExe screenshot}";
            };

            colors = {
                focused = {
                    border = "$blue";
                    background = "$base";
                    text = "$text";
                    indicator = "$rosewater";
                    childBorder = "$lavender";
                };
                focusedInactive = {
                    border = "$overlay0";
                    background = "$base";
                    text = "$text";
                    indicator = "$rosewater";
                    childBorder = "$overlay0";
                };
                unfocused = {
                    border = "$overlay0";
                    background = "$base";
                    text = "$text";
                    indicator = "$rosewater";
                    childBorder = "$overlay0";
                };
                urgent = {
                    border = "$peach";
                    background = "$base";
                    text = "$peach";
                    indicator = "$overlay0";
                    childBorder = "$peach";
                };
            };
        };
    };

    programs.swaylock = {
        enable = true;
        settings = {
            show-failed-attempts = true;
        };
    };

    services.swayidle = {
        enable = true;
        events = {
            "before-sleep" = "${pkgs.swaylock}/bin/swaylock -f";
        };
    };
}
