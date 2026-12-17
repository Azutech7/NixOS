# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

    options.modules.common.input.via = {
        enable = lib.mkEnableOption "common.input.via";
    };

    config = lib.mkIf config.modules.common.input.via.enable {
        
        hardware.keyboard.qmk.enable = true;

        environment.systemPackages = with pkgs; [
            via
        ];

        services.udev.packages = with pkgs; [
            via
            qmk-udev-rules
        ];

    };
}
