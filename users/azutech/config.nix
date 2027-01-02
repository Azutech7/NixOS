# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    imports = [
        ./theme-profile.selenized.nix
    ];

    modules = {
        bash.enable = true;
        btop.enable = true;
        cava.enable = true;
        firefox.enable = true;
        fastfetch.enable = true;
        kitty.enable = true;
        micro.enable = true;
        sops.enable = true;
        theme.enable = true;
        wayland-clipboard.enable = true;

        environment = {
            noctalia.enable = true;
            noctalia.umbriel-support.enable = true;
            noctalia.theme-support.enable = true;
            umbriel.enable = true;
            luciole.enable = true;
        };

        programs = {
            bitwarden.enable = true;
            discord.enable = true;
            feishin.enable = true;
            flatpak.enable = true;
            flatpak.sober.enable = true;
            gimp.enable = true;
            heroic-games-launcher.enable = true;
            inkscape.enable = true;
            jellyfin.enable = true;
            kdenlive.enable = true;
            kicad.enable = true;
            krita.enable = true;
            libreoffice.enable = true;
            notion.enable = true;
            nvf.enable = true;
            prism-launcher.enable = true;
            vlc.enable = true;
            vscodium.enable = true;
            zoom.enable = true;
        };
    };

    home.packages = with pkgs; [
        # Empty, for now
    ];

    programs.git.enable = true;
	programs.git.settings = {
		user.name = "Mason Heuberger (Azutech, Azutech7)";
		user.email = "masonheuberger@gmail.com";
	};

}
