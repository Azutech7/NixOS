# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.heroic-games-launcher = {
        enable = lib.mkEnableOption "programs.heroic-games-launcher";
    };
    
    config = lib.mkIf config.modules.programs.heroic-games-launcher.enable {
        
        home.packages = with pkgs; [
            heroic
        ];

    };
}