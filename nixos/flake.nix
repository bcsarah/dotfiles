{
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
        nix-flatpak.url = "github:gmodena/nix-flatpak";

        home-manager = {
            url = "github:nix-community/home-manager/release-26.11";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = inputs@{ nixpkgs, home-manager, nix-flatpak, ... }: {
        nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";

            modules = [
                ./configuration.nix
                home-manager.nixosModules.default
                nix-flatpak.nixosModules.nix-flatpak

                {
                    home-manager.useGlobalPkgs = true;
                    home-manager.useUserPackages = true;
                    home-manager.users.bcsarah = ./home.nix;
                }
            ];
        };
    };
}
