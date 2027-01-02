# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.libreoffice = {
        enable = lib.mkEnableOption "programs.libreoffice";
    };
    
    config = lib.mkIf config.modules.programs.libreoffice.enable {
        
        programs.libreoffice = {
            enable = true;
        };

    };
}