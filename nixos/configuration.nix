{ ... }:

{
    imports = [
        ./hardware-configuration.nix
        ./modules/loader.nix
        ./modules/users.nix
        ./modules/pkgs.nix
    ];

    # Others
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    system.stateVersion = "26.11";  # Did you read the comment?
}
