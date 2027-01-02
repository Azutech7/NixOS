# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.environment.ly = {
        enable = lib.mkEnableOption "environment.ly";
    };

    config = lib.mkIf config.modules.environment.ly.enable {

        services.displayManager.ly.enable = true;

    };
}
