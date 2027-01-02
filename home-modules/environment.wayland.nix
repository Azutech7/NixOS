# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.environment.wayland.enable = lib.mkEnableOption "environment.wayland";

	config = lib.mkIf config.modules.environment.wayland.enable {

        home.sessionVariables = {
            # For some compatability
            QT_QPA_PLATFORM = "wayland;xcb";
        };
		
	};
}
