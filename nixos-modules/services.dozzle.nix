# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.dozzle = {
        enable = lib.mkEnableOption "services.dozzle";
    };

    config = lib.mkIf config.modules.services.dozzle.enable {

        # Canceled for the time being

    };
}


