# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

    options.modules.common.hardware.automatic-compatability = {
        enable = lib.mkEnableOption "common.hardware.automatic-compatability";
    };

    config = lib.mkIf config.modules.common.hardware.automatic-compatability.enable {

        hardware = {
            enableAllHardware = true;
            enableAllFirmware = true;
        };

    };
}

