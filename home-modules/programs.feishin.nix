# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.feishin = {
        enable = lib.mkEnableOption "programs.feishin";
    };
    
    config = lib.mkIf config.modules.programs.feishin.enable {
        
        home.packages = with pkgs; [
            feishin
        ];

    };
}