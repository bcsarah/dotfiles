{ config, pkgs, ... }:

{
    # Users
    users.users.bcsarah = {	# i :3
        isNormalUser = true;
        description = "Better Call Sarah";
        extraGroups = [ "networkmanager" "wheel" ];
        shell = pkgs.zsh;
    };

    users.defaultUserShell = pkgs.zsh;


    # Locales
    time.timeZone = "America/Maceio";
    time.hardwareClockInLocalTime = true;

    i18n.defaultLocale = "en_US.UTF-8";
    console.keyMap = "us-intl";

    i18n.extraLocaleSettings = {
        LC_ADDRESS = "pt_BR.UTF-8";
        LC_IDENTIFICATION = "pt_BR.UTF-8";
        LC_MEASUREMENT = "pt_BR.UTF-8";
        LC_MONETARY = "pt_BR.UTF-8";
        LC_NAME = "pt_BR.UTF-8";
        LC_NUMERIC = "pt_BR.UTF-8";
        LC_PAPER = "pt_BR.UTF-8";
        LC_TELEPHONE = "pt_BR.UTF-8";
        LC_TIME = "pt_BR.UTF-8";
    };
}
