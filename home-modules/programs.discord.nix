# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.discord = {
        enable = lib.mkEnableOption "programs.discord";
    };
    
    config = lib.mkIf config.modules.programs.discord.enable {
        
        home.packages = with pkgs; [
            discord
        ];

    };
}