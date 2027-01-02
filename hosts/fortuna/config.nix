# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{ 
    imports = [
        ./file-systems.nix
    ];

    modules = {
        common = {
            accept-flake-config.enable = true;

            audio.pipewire.enable = true;

            boot.enable = true;

            extra-experimental-features.enable = true;

            hardware.automatic-compatability.enable = true;
            hardware.graphics.intel-mesa.enable = true;
            hardware.graphics.enable = true;
            hardware.graphics.nvidia.enable = true;
            hardware.graphics.nvidia.power-fix.enable = true;

            home-manager.backup.enable = true;

            input.disable-usb-power-management.enable = true;

            network.avahi.enable = true;
            network.bluetooth.enable = true;
            network.captive-browser.enable = true;
            network.network-manager.enable = true;
            network.openssh.enable = true;
            network.printing.enable = true;
            
            nixpkgs.allow-unfree.enable = true;

            security.auditd.enable = true;
            security.gnupg.enable = true;
            security.network.fail2ban.enable = true;
            security.network.firewall.enable = true;
            security.network.tailscale.enable = true;
            security.pam.enable = true;
            security.sops.enable = true;

            storage.btrfs.auto-scrub.enable = true;
            storage.space-optimizations.enable = true;
        };

        environment.noctalia = {
            enable = true;
            greeter.enable = true;
        };
        environment.umbriel = {
            enable = true;
            make-default = true;
        };
        environment.luciole = {
            enable = true;
        };

        programs.firefox.enable = true;
        programs.flatpak.enable = true;
        programs.java.enable = true;
        programs.steam.enable = true;
    };

    environment.systemPackages = with pkgs; [
        micro
        wget
        git
        yazi
        btop
        unzip
        p7zip-rar
        fzf
        libgcc
        tree
        parted
        unrar
        engrampa
    ];

    users.users.azutech = {
        isNormalUser = true;
        group = "azutech";
        extraGroups = [
            "wheel"
            "networkmanager"
        ];
    };

    users.groups.azutech = {};

    time.timeZone = "America/Los_Angeles";

    system.stateVersion = "26.05";

}