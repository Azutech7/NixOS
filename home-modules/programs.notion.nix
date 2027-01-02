# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.notion = {
        enable = lib.mkEnableOption "programs.notion";
    };
    
    config = lib.mkIf config.modules.programs.notion.enable {
        
        home.packages = with pkgs; [
            notion-app-enhanced
        ];

    };
}