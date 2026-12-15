{
    inputs,
    pkgs,
    lib,
    ...
}:
{
    imports = [
        ./modules
    ];

    home.packages = with pkgs; [
        ripgrep
        fd
        python314
        nload # for network speeds
        bluetuith # bluetooth

        # nighlight
        pkgs.gammastep
        (pkgs.writeShellScriptBin "nightlight" ''
            ${pkgs.procps}/bin/pkill -f 'gammastep.* -O' 2>/dev/null
            case "$1" in
              on)  ${pkgs.util-linux}/bin/setsid -f ${pkgs.gammastep}/bin/gammastep -O "''${2:-3000}" >/dev/null 2>&1 ;;
              off) ;;
              *)   echo "usage: nightlight on [temperature] | off"; exit 1 ;;
            esac
        '')

        baobab # disk usage analyzer
        libreoffice
        typst
        musescore
        discord
        signal-desktop

        inputs.mistral-vibe.packages.${pkgs.stdenv.hostPlatform.system}.default
        claude-code
    ];

    catppuccin = {
        enable = true;
        autoEnable = true;
        flavor = "frappe";
    };

    programs.fish = {
        enable = true;
        interactiveShellInit = ''
            set -g fish_greeting   # disable the welcome message
        '';
    };

    programs.starship = {
        enable = true;
        settings = {
            add_newline = false;
        };
    };

    programs.kitty = {
        enable = true;
        settings = {
            cursor_blink_interval = 0;
            confirm_os_window_close = 0;
            enable_audio_bell = false;
            scrollback_lines = 10000;
        };
        shellIntegration.mode = "no-cursor";
    };

    programs.git = {
        enable = true;
        settings = {
            init.defaultBranch = "main";
        };
    };

    programs.fuzzel.enable = true;
    services.mako.enable = true;

    programs.swayimg = {
        enable = true;
        initLua = ''
            swayimg.imagelist.adjacent = true
            swayimg.viewer.on_key("h", function()
              swayimg.viewer.open("next")
            end)
            swayimg.viewer.on_key("l", function()
              swayimg.viewer.open("prev")
            end)
        '';
    };

    programs.zathura.enable = true;
    catppuccin.zathura.enable = false;

    programs.zoxide.enable = true;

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
