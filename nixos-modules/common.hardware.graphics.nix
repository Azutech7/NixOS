# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

    options.modules.common.hardware.graphics = {
        enable = lib.mkEnableOption "common.hardware.graphics";
    };

    config = lib.mkIf config.modules.common.hardware.graphics.enable {
         
        hardware.graphics.enable = true;
        hardware.graphics.enable32Bit = true;

    };
}
