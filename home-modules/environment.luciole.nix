# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.environment.luciole = {
        enable = lib.mkEnableOption "environment.luciole";
    };

    config = lib.mkIf config.modules.environment.luciole.enable {

        programs.luciole = {
            enable = true;

            settings = {
                browser = {
                    view_mode = "list";
                    show_hidden = true;
                    date_format	= "iso";
                    time_format	= "24h";
                };
            };
        };

    };
}
