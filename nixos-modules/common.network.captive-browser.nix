# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

    options.modules.common.network.captive-browser = {
        enable = lib.mkEnableOption "common.network.captive-browser";
    };

	config = lib.mkIf config.modules.common.network.captive-browser.enable {
            
        environment.systemPackages = with pkgs; [
            captive-browser
        ];
		
	};
}
