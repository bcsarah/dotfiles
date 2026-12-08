{
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

        home-manager = {
            url = "github:nix-community/home-manager/release-26.11";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = inputs@{ nixpkgs, home-manager, ... }: {
        nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";

            modules = [
                ./configuration.nix

                home-manager.nixosModules.default

                {
                    home-manager.useGlobalPkgs = true;
                    home-manager.useUserPackages = true;

                    home-manager.users.bcsarah = ./home.nix;
                }
            ];
        };
    };
}
