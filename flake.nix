{
    description = "My NixOS configuration";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
        home-manager = {
            url = "github:nix-community/home-manager/release-26.11";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        catppuccin = {
            url = "github:catppuccin/nix/release-26.11";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        mistral-vibe = {
            url = "github:mistralai/mistral-vibe";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        lean-helix-view = {
            url = "github:wyattgill9/lean-helix-view/166ca63f5ce6f96706b8b3699b77b284c8ea66e4";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs =
        { nixpkgs, home-manager, ... }@inputs:
        {
            nixosConfigurations.nixwork = nixpkgs.lib.nixosSystem {
                specialArgs = { inherit inputs; };
                modules = [
                    ./configuration.nix
                    home-manager.nixosModules.home-manager
                    {
                        home-manager.useGlobalPkgs = true;
                        home-manager.useUserPackages = true;
                        home-manager.backupFileExtension = "backup";
                        home-manager.extraSpecialArgs = { inherit inputs; };
                        home-manager.users.lice = {
                            imports = [
                                ./home.nix
                                inputs.catppuccin.homeModules.catppuccin
                            ];
                        };
                    }
                ];
            };
        };
}
