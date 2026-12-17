# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

	options.modules.common.network.openssh = {
        enable = lib.mkEnableOption "common.network.openssh";
    };

	config = lib.mkIf config.modules.common.network.openssh.enable {

        services.openssh = {
            enable = true;
            openFirewall = true;
        };
        
    };
}
