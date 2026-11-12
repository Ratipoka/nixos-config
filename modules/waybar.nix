{ ... }:
{
    catppuccin.waybar.enable = false;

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

            clock = {
                format = "{:%H:%M}";
            };
            pulseaudio = {
                format = "{volume}%";
                format-muted = "󰸈";
            };
            network = {
                format-wifi = "{essid} {signalStrength}%";
                format-ethernet = "wired";
                format-disconnected = "offline";
            };
            battery = {
                format = "{capacity}%";
                format-time = "{H}h{M}";
                states = {
                    warning = 25;
                    critical = 10;
                };
            };
            tray.spacing = 8;
        };
    };
}
