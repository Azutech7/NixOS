# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.gimp = {
        enable = lib.mkEnableOption "programs.gimp";
    };
    
    config = lib.mkIf config.modules.programs.gimp.enable {
        
        home.packages = with pkgs; [
            gimp
        ];

    };
}