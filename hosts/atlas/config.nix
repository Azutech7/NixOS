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

            boot.enable = true;

            extra-experimental-features.enable = true;

            hardware.automatic-compatability.enable = true;
            hardware.disable-intel-amt.enable = true;
            hardware.graphics.intel-mesa.enable = true;

            home-manager.backup.enable = true;

            network.anti-panic.enable = true;
            network.avahi.enable = true;
            network.network-manager.enable = true;
            network.openssh.enable = true;

            nixpkgs.allow-unfree.enable = true;

            security.gnupg.enable = true;
            security.network.adguard-home.enable = true;
            security.network.dnscrypt-proxy.enable = true;
            security.network.firewall.enable = true;
            security.network.tailscale.enable = true;
            security.network.tailscale.host = true;
            security.network.unbound.enable = true;
            security.pam.enable = true;

            storage.btrfs.auto-scrub.enable = true;
            storage.space-optimizations.enable = true;
        };

        services = {
            services.aiostreams.enable = true;
            services.caddy.enable = true;
            services.docker.enable = true;
            services.feishin.enable = true;
            services.glances.enable = true;
            services.lidarr.enable = true;
            services.mcserver.dashboard.enable = true;
            services.mcserver.enable = true;
            services.navidrome.enable = true;
            services.pdftools.enable = true;
            services.removebg.enable = true;
            services.slskd.enable = true;
            services.suwayomi.enable = true;
        };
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
    ];

    users.users.server-manager = {
        isNormalUser = true;
        group = "server-manager";
        extraGroups = [
            "wheel"
            "networkmanager"
            "docker"
        ];
    };

    users.groups.server-manager = {};

    time.timeZone = "America/Los_Angeles";

    system.stateVersion = "26.05";

}