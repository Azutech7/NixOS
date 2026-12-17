# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

    options.modules.common.input.touchpad = {
        enable = lib.mkEnableOption "common.input.touchpad";
    };

    config = lib.mkIf config.modules.common.input.touchpad.enable {
        
        services.libinput.enable = true;

    };
}
