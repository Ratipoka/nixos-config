{ config, lib, ... }:
{
    imports = [
        ./modules
    ];

    programs.alacritty = {
        enable = true;
        theme = "catppuccin_frappe";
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

    # don't change this
    home.stateVersion = "26.05";
}
