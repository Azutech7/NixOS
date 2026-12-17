# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.jellyfin = {
        enable = lib.mkEnableOption "programs.jellyfin";
    };
    
    config = lib.mkIf config.modules.programs.jellyfin.enable {
        
        home.packages = with pkgs; [
            jellyfin-media-player
        ];

    };
}