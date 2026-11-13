{ ... }:
{
    programs.waybar = {
        enable = true;
        systemd.enable = true; # starts and stops waybar with sway

        settings.mainBar = {
            layer = "top";
            position = "top";
            height = 28;

            modules-left = [
                "sway/workspaces"
                "sway/mode"
                "sway/window"
            ];
            modules-center = [ "clock" ];
            modules-right = [
                "pulseaudio"
                "network"
                "cpu"
                "memory"
                "temperature"
                "battery"
            ];

            "sway/window" = {
                max-length = 40;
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
                format = "{capacity:3}% {icon}  ";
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
                min-length = 9;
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
            }
            #workspaces button {
              min-width: 0;
              padding: 0 6px;
              border: none;
              border-radius: 2;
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
              background: @blue;
              color: @base;
            }

            #clock, #pulseaudio, #network, #cpu, #memory, #temperature #battery {
              padding: 0 7px;
              background: @base;
            }
            #battery.warning { color: @peach; }
            #battery.critical { color: @red; }

            #window {
              color: @sapphire
            }
            #clock {
              color: @sky;
            }
            #pulseaudio {
              color: @teal;
            }
            #network {
              color: @green;
            }
            #cpu {
              color: @yellow;
            }
            #memory {
              color: @peach;
            }
            #temperature {
              color: @red;
            }
            #battery {
              color: @mauve;
            }
        '';
    };
}
