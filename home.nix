{ pkgs, lib, ... }:
{
    imports = [
        ./modules
    ];

    home.packages = with pkgs; [
        ripgrep
        fd
        nload # for network speeds
        bluetuith # bluetooth
        python314
    ];

    catppuccin = {
        enable = true;
        flavor = "frappe";
    };

    programs.alacritty = {
        enable = true;
        settings.window = {
            padding = {
                x = 10;
                y = 10;
            };
            dynamic_padding = true;
        };
    };

    programs.git = {
        enable = true;
        settings = {
            # TODO :
            # user.name = "Your Name";
            # user.email = "you@example.com";
            init.defaultBranch = "main";
        };
    };

    programs.fuzzel.enable = true;

    programs.zathura.enable = true;
    catppuccin.zathura.enable = false;

    programs.swayimg = {
        enable = true;
        settings = {
            list.all = "yes";
            "keys.viewer" = {
                h = "next_file";
                l = "prev_file";
            };
        };
    };

    services.mako.enable = true;

    # Defaults
    xdg.mimeApps = {
        enable = true;
        defaultApplications =
            lib.genAttrs [
                "image/png"
                "image/jpeg"
                "image/gif"
                "image/webp"
                "image/avif"
                "image/heif"
                "image/jxl"
                "image/bmp"
                "image/tiff"
                "image/svg+xml"
            ] (_: "swayimg.desktop")
            // lib.genAttrs [
                "text/html"
                "x-scheme-handler/http"
                "x-scheme-handler/https"
                "x-scheme-handler/about"
                "x-scheme-handler/unknown"
            ] (_: "firefox.desktop")
            // {
                "application/pdf" = "org.pwmt.zathura.desktop";
            };
    };

    # env
    home.sessionVariables.BROWSER = "firefox";

    # don't change this
    home.stateVersion = "26.05";
}
