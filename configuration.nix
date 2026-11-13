# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
    pkgs,
    ...
}:

{
    imports = [
        # Include the results of the hardware scan.
        ./hardware-configuration.nix
    ];

    # Use the systemd-boot EFI boot loader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.systemd-boot.configurationLimit = 10;
    boot.loader.efi.canTouchEfiVariables = true;

    nixpkgs.config.allowUnfree = true;
    nix.settings = {
        experimental-features = [
            "nix-command"
            "flakes"
        ];
        auto-optimise-store = true;
    };

    networking.hostName = "nixwork"; # Define your hostname.
    networking.networkmanager.enable = true;

    time.timeZone = "Europe/Paris";

    i18n.defaultLocale = "en_US.UTF-8";
    console.keyMap = "fr";

    hardware.enableRedistributableFirmware = true;
    hardware.bluetooth.enable = true;

    services.pipewire = {
        enable = true;
        pulse.enable = true;
    };

    # Enable touchpad support (enabled default in most desktopManager).
    services.libinput.enable = true;

    # Enable electron apps on wayland
    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    users.users.lice = {
        isNormalUser = true;
        extraGroups = [
            "wheel"
            "networkmanager"
        ]; # wheel : ‘sudo’
    };

    programs.git.enable = true;
    programs.firefox.enable = true;
    programs.sway = {
        enable = true;
        wrapperFeatures.gtk = true;
    };

    environment.systemPackages = with pkgs; [
        alacritty
        helix
        nil
        powertop
        gcc16
        _7zip-zstd
        python314
        nload # for network speeds
        bluetuith # bluetooth
        # for sway
        waybar
        mako
        libnotify
        fuzzel
        papirus-icon-theme
        slurp
        wl-clipboard
    ];

    fonts.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
    ];

    services.greetd = {
        enable = true;
        useTextGreeter = true;
        settings.default_session = {
            command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --asterisks --cmd sway";
            user = "greeter";
        };
    };

    # Enable the OpenSSH daemon.
    # services.openssh.enable = true;

    # Open ports in the firewall.
    # networking.firewall.allowedTCPPorts = [ ... ];
    # networking.firewall.allowedUDPPorts = [ ... ];
    # Or disable the firewall altogether.
    # networking.firewall.enable = false;

    # Copy the NixOS configuration file and link it from the resulting system
    # (/run/current-system/configuration.nix). This is useful in case you
    # accidentally delete configuration.nix.
    # system.copySystemConfiguration = true;

    # This option defines the first version of NixOS you have installed on this particular machine,
    # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
    #
    # Most users should NEVER change this value after the initial install, for any reason,
    # even if you've upgraded your system to a new NixOS release.
    #
    # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
    # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
    # to actually do that.
    #
    # This value being lower than the current NixOS release does NOT mean your system is
    # out of date, out of support, or vulnerable.
    #
    # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
    # and migrated your data accordingly.
    #
    # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
    system.stateVersion = "26.05"; # Did you read the comment?
}
