# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.steam = {
        enable = lib.mkEnableOption "programs.steam";
    };

    config = lib.mkIf config.modules.programs.steam.enable {

        programs.steam = {
            enable = true;

            remotePlay.openFirewall = true;
            dedicatedServer.openFirewall = true;

            # Prevents 'Steam' from appearing as a DE
            gamescopeSession.enable = false;

            extraCompatPackages = with pkgs; [
                proton-ge-bin
            ];
        };

        programs.gamescope = {
            enable = true;
            capSysNice = true;
        };

    };
}
