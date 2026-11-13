{ ... }:
{
    programs.waybar = {
        enable = true;
        systemd.enable = true; # starts and stops waybar with sway

        settings.mainBar = {
            layer = "top";
            position = "top";

            modules-left = [
                "sway/workspaces"
                "sway/mode"
                "bluetooth"
                "network"
                "sway/window"
            ];
            modules-center = [ "clock" ];
            modules-right = [
                "pulseaudio"
                "cpu"
                "memory"
                "temperature"
                "battery"
            ];

            bluetooth = {
                interval = 2;
                format = "{device_alias} 󰂯";
                format-off = "󰂲";
                format-on = "󰂯";
            };
            network = {
                interval = 2;
                format-wifi = "{essid} {icon}";
                format-ethernet = "wired";
                format-disconnected = "disconnected 󰖪";
                format-alt = "󰇚{bandwidthDownBytes:4} 󰕒{bandwidthUpBytes:4}";
                format-icons = [
                    "󰤯"
                    "󰤟"
                    "󰤢"
                    "󰤥"
                    "󰤨"
                ];
                align = 1;
                min-length = 7;
                max-length = 25;
            };
            "sway/window" = {
                align = 0;
                min-length = 30;
                max-length = 30;
            };
            clock = {
                format = "{:%H:%M} ";
            };
            pulseaudio = {
                format = "{volume}% {icon}";
                format-muted = "{volume}% 󰸈";
                format-icons = [
                    ""
                    ""
                ];
                align = 1;
                min-length = 7;
            };
            cpu = {
                format = "{usage:3}% ";
                align = 1;
                min-length = 7;
            };
            memory = {
                format = "{percentage:3}% ";
                align = 1;
                min-length = 7;
            };
            temperature = {
                format = "{temperatureC:3}°C {icon}";
                format-icons = [
                    ""
                    ""
                    ""
                ];
                align = 1;
                min-length = 8;
            };
            battery = {
                format = "{capacity:3}% {icon} ";
                format-icons = [
                    ""
                    ""
                    ""
                    ""
                    ""
                ];
                states = {
                    warning = 30;
                    critical = 10;
                };
                align = 1;
                min-length = 7;
            };
        };

        # #workspaces button {
        #   padding: 0 8px;
        #   color: @subtext0;
        # }

        style = ''
            * {
              font-family: "JetBrainsMono Nerd Font";
              font-size: 13px;
            }

            window#waybar {
              background: @base;
              color: @text;
            }

            #workspaces {
              margin-left: 7px;
              margin-right: 7px;
              margin-bottom: 3px;
            }
            #workspaces button {
              min-width: 0;
              padding: 2 6px;
              border: none;
              border-radius: 4;
              box-shadow: none;
              text-shadow: none;
              background: @base;
              color: @subtext0;
            }
            #workspaces button:hover {
              background: @surface0;
              color: @text;
            }
            #workspaces button.visible {
              color: @text;
            }
            #workspaces button.focused {
              background: @lavender;
              color: @base;
            }

            #bluetooth, #network, #window, #clock, #pulseaudio, #cpu, #memory, #temperature, #battery {
              padding: 0 12px;
              background: @base;
            }
            #battery.warning { color: @peach; }
            #battery.critical { color: @red; }

            #mode {
              border: 2px solid @red;
              border-radius: 0;
              color: @blue;
            }
            #bluetooth {
              color: @blue;
            }
            #network {
              color: @sapphire;
            }
            #window {
              color: @sky;
            }
            #clock {
              color: @teal;
            }
            #pulseaudio {
              color: @green;
            }
            #cpu {
              color: @yellow;
            }
            #memory {
              color: @peach;
            }
            #temperature {
              color: @maroon;
            }
            #battery {
              color: @mauve;
            }
        '';
    };
}
