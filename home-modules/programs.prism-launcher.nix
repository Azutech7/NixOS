# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.programs.prism-launcher = {
        enable = lib.mkEnableOption "programs.prism-launcher";
    };
    
    config = lib.mkIf config.modules.programs.prism-launcher.enable {
        
        home.packages = with pkgs; [
            (prismlauncher.override {
                jdks = [
                    jdk25
                    jdk21
                    jdk17
                    jdk8
                ];
            })
        ];

    };
}