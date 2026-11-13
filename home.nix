{ pkgs, ... }:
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

    services.mako.enable = true;

    # Defaults
    xdg.mimeApps = {
        enable = true;
        defaultApplications."application/pdf" = "org.pwmt.zathura.desktop";
    };

    # don't change this
    home.stateVersion = "26.05";
}
