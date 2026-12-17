# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, pkgs, lib, host, ... }: {

    options.modules.environment.umbriel = {
        enable = lib.mkEnableOption "environment.umbriel";

        make-default = lib.mkEnableOption "environment.umbriel.make-default";
    };

    config = lib.mkIf config.modules.environment.umbriel.enable (
        lib.mkMerge [
            {
                programs.umbriel.enable = true;
            }

            (lib.mkIf config.modules.environment.umbriel.make-default {
                services.displayManager.defaultSession = "umbriel";
            })
        ]
    );
}
