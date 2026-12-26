{
    pkgs,
    config,
    lib,
    ...
}:
let
    tfc = pkgs.xdg-desktop-portal-termfilechooser;
in
{
    programs.yazi = {
        enable = true;
        initLua = ''
            require("zoxide"):setup {
                update_db = true,
            }
        '';
    };

    # file chooser
    xdg.configFile."xdg-desktop-portal-termfilechooser/config".text = ''
        [filechooser]
        cmd=${tfc}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
        default_dir=$HOME
        env=TERMCMD='${lib.getExe pkgs.kitty} --title "File chooser"'
            PATH="${lib.makeBinPath [ config.programs.yazi.package ]}:$PATH"
        open_mode=suggested
        save_mode=last
    '';
}
