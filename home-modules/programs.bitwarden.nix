# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.bitwarden = {
        enable = lib.mkEnableOption "programs.bitwarden";
    };
    
    config = lib.mkIf config.modules.programs.bitwarden.enable {
        
        home.packages = with pkgs; [
            bitwarden-desktop
            bitwarden-cli
        ];

    };
}