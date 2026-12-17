# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

    options.modules.common.laptop.battery-optimizations = {
        enable = lib.mkEnableOption "common.laptop.battery-optimizations";
    };

    config = lib.mkIf config.modules.common.laptop.battery-optimizations.enable {

        powerManagement.enable = true;
        services.thermald.enable = true;
        
        services.tlp = {
            enable = true;
            pd.enable = true;
        };

        services.power-profiles-daemon.enable = false;

        services.upower.enable = true;

    };
}
