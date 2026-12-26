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
        (python314.withPackages (ps: [
            # for cat eduroam
            ps.dbus-python
            ps.cryptography
        ]))
        bluetuith # bluetooth
        syncthing
        restic # backups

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

        typst
        lean4

        baobab # disk usage analyzer
        libreoffice
        musescore
        signal-desktop

        inputs.mistral-vibe.packages.${pkgs.stdenv.hostPlatform.system}.default
        claude-code

        # because discord alone has a bug, that is fixed now, but not in 26.11
        # see https://github.com/NixOS/nixpkgs/pull/596428
        (pkgs.discord.override {
            unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
                nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.jq ];
                postInstall = (old.postInstall or "") + ''
                    for app in $out/opt/*/; do
                      jq --arg root "''${app}modules" \
                        '. + { disableUpdater: true, localModulesRoot: $root }' \
                        "$app/resources/build_info.json" > build_info.json
                      install -m444 build_info.json "$app/resources/build_info.json"
                    done
                '';
            });
        })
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

    # restic ignore patterns
    xdg.configFile."restic/excludes.txt".text = ''
        .venv
        target
    '';

    # using vscodium for lean, because helix's lean integration is quite poor
    # I tried lean-helix-view but I was missing \alpha -> α
    programs.vscodium = {
        enable = true;
        profiles.default.extensions = with pkgs.vscode-extensions; [
            leanprover.lean4
        ];
    };

    # Defaults

    # custom MIME type for lean files, without it :
    # ❯ xdg-mime query filetype test.lean
    # text/plain
    xdg.dataFile."mime/packages/lean.xml".text = ''
        <?xml version="1.0" encoding="utf-8"?>
        <mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
          <mime-type type="text/x-lean">
            <comment>Lean source code</comment>
            <sub-class-of type="text/plain"/>
            <glob pattern="*.lean" weight="60"/>
          </mime-type>
        </mime-info>
    '';
    # to actually apply the change
    home.activation.updateMimeDatabase = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        run ${pkgs.shared-mime-info}/bin/update-mime-database $HOME/.local/share/mime
    '';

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
                "text/x-lean" = "codium.desktop";
            };
    };

    # env
    home.sessionVariables.BROWSER = "firefox";

    # don't change this
    home.stateVersion = "26.05";
}
