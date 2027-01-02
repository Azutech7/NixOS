# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.krita = {
        enable = lib.mkEnableOption "programs.krita";
    };
    
    config = lib.mkIf config.modules.programs.krita.enable {
        
        home.packages = with pkgs; [
            krita
        ];

    };
}