{ config, lib, ... }:
{
  imports = [
    ./modules
  ];

  programs.alacritty = {
      enable = true;
      theme = "catppuccin_frappe";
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

  home.stateVersion = "26.05"; # Did you read the comment?
}  
