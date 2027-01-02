# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    imports = [
        # Flake
        inputs.sops-nix.homeManagerModules.sops
        inputs.noctalia.homeModules.default
        inputs.umbriel.homeModules.default
        inputs.luciole.homeModules.default
        inputs.nvf.homeModules.default
        inputs.nix-flatpak.homeManagerModules.nix-flatpak

        # Files
        ./bash.nix
        ./btop.nix
        ./cava.nix
        ./environment.cosmic.nix
        ./environment.luciole.nix
        ./environment.noctalia.nix
        ./environment.umbriel.nix
        ./environment.wayland.nix
        ./fastfetch.nix
        ./firefox.nix
        ./fuzzel.nix
        ./hyprland.hypridle.nix
        ./hyprland.hyprlock.nix
        ./hyprland.hyprshot.nix
        ./hyprland.nix
        ./kitty.nix
        ./mako.nix
        ./micro.nix
        ./programs.bitwarden.nix
        ./programs.discord.nix
        ./programs.feishin.nix
        ./programs.flatpak.nix
        ./programs.flatpak.sober.nix
        ./programs.gimp.nix
        ./programs.heroic-games-launcher.nix
        ./programs.inkscape.nix
        ./programs.jellyfin.nix
        ./programs.kdenlive.nix
        ./programs.kicad.nix
        ./programs.krita.nix
        ./programs.libreoffice.nix
        ./programs.notion.nix
        ./programs.nvf.nix
        ./programs.prism-launcher.nix
        ./programs.vlc.nix
        ./programs.vscodium.nix
        ./programs.zoom.nix
        ./sops.nix
        ./spotify-player.nix
        ./theme.nix
        ./vesktop.nix
        ./waybar.nix
        ./wayland-clipboard.nix
    ];
}