{ pkgs, ... }:

{
    # Bootloader
    boot.loader = {
        efi.canTouchEfiVariables = true;
        timeout = 3;

        grub = {
            enable = true;
            device = "nodev";
            efiSupport = true;
            #useOSProber = true;
            configurationLimit = 5;
        };
    };

    # Kernel
    boot.kernelPackages = pkgs.linuxPackages_latest;

    # Audio
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        # jack.enable = true;
    };

    services.pulseaudio.enable = false;
    security.rtkit.enable = true;

    # Network
    networking.networkmanager.enable = true;
    networking.hostName = "nixos";

    # Firewall
    networking.firewall = {
        enable = true;
        # allowedTCPPorts = [ 53317 ];
        # allowedUDPPorts = [ 53317 ];
    };

    # Games
    services.udev.packages = with pkgs; [ game-devices-udev-rules ];
    hardware.uinput.enable = true;

    # Others
    nix.settings.warn-dirty = false;
    hardware.bluetooth.enable = true;
    services.power-profiles-daemon.enable = true;
}
