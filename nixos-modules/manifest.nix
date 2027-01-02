# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    imports = [
        # Flake
        inputs.sops-nix.nixosModules.sops
        inputs.noctalia.nixosModules.default
        inputs.noctalia-greeter.nixosModules.default
        inputs.umbriel.nixosModules.default
        inputs.luciole.nixosModules.default
        inputs.nvf.nixosModules.default
        inputs.nix-flatpak.nixosModules.nix-flatpak

        # Files
        ./common.accept-flake-config.nix
        ./common.audio.pipewire.nix
        ./common.boot.nix
        ./common.boot.plymouth.nix
        ./common.extra-experimental-features.nix
        ./common.hardware.automatic-compatability.nix
        ./common.hardware.disable-intel-amt.nix
        ./common.hardware.graphics.intel-mesa.nix
        ./common.hardware.graphics.nix
        ./common.hardware.graphics.nvidia.nix
        ./common.hardware.graphics.nvidia.power-fix.nix
        ./common.home-manager.backup.nix
        ./common.input.disable-usb-power-management.nix
        ./common.input.touchpad.nix
        ./common.input.via.nix
        ./common.laptop.battery-optimizations.nix
        ./common.network.anti-panic.nix
        ./common.network.avahi.nix
        ./common.network.bluetooth.nix
        ./common.network.captive-browser.nix
        ./common.network.network-manager.nix
        ./common.network.openssh.nix
        ./common.network.printing.nix
        ./common.nixpkgs.allow-unfree.nix
        ./common.security.auditd.nix
        ./common.security.gnupg.nix
        ./common.security.network.adguard-home.nix
        ./common.security.network.crowdsec.nix
        ./common.security.network.dnscrypt-proxy.nix
        ./common.security.network.fail2ban.nix
        ./common.security.network.firewall.nix
        ./common.security.network.tailscale.nix
        ./common.security.network.unbound.nix
        ./common.security.pam.nix
        ./common.security.sops.nix
        ./common.storage.btrfs.auto-scrub.nix
        ./common.storage.space-optimizations.nix
        ./environment.cosmic.nix
        ./environment.hyprland.nix
        ./environment.luciole.nix
        ./environment.ly.nix
        ./environment.nix
        ./environment.noctalia.nix
        ./environment.umbriel.nix
        ./programs.firefox.nix
        ./programs.flatpak.nix
        ./programs.java.nix
        ./programs.steam.nix
        ./services.aiostreams.nix
        ./services.bentopdf.nix
        ./services.caddy.nix
        ./services.cyberchef.nix
        ./services.docker.nix
        ./services.feishin.nix
        ./services.flaresolverr.nix
        ./services.glances.nix
        ./services.homepage.nix
        ./services.it-tools.nix
        ./services.jellyfin.nix
        ./services.lidarr.nix
        ./services.mcserver.backups.nix
        ./services.mcserver.dashboard.nix
        ./services.mcserver.nix
        ./services.navidrome.nix
        ./services.prowlarr.nix
        ./services.rdt-client.nix
        ./services.removebg.nix
        ./services.searxng.nix
        ./services.slskd.nix
        ./services.soularr.nix
        ./services.suwayomi.nix
        ./services.vane.nix
        ./services.vert.nix
    ];
}