# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.zoom = {
        enable = lib.mkEnableOption "programs.zoom";
    };
    
    config = lib.mkIf config.modules.programs.zoom.enable {
        
        home.packages = with pkgs; [
            zoom-us
        ];

    };
}