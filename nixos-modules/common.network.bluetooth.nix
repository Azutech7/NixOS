# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.common.network.bluetooth = {
        enable = lib.mkEnableOption "common.network.bluetooth";
    };

    config = lib.mkIf config.modules.common.network.bluetooth.enable {

        hardware.bluetooth.enable = true;

    };
}
