# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.beszel = {
        enable = lib.mkEnableOption "services.beszel";
    };

    config = lib.mkIf config.modules.services.beszel.enable {

        # Canceled for the time being

    };
}


