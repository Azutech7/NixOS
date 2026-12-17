# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

    options.modules.common.network.avahi = {
        enable = lib.mkEnableOption "common.network.avahi";
    };

    config = lib.mkIf config.modules.common.network.avahi.enable {
        
        services.avahi = {
            enable = true;
            nssmdns4 = true;
        };

    };
}
