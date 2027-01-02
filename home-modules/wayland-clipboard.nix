# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.wayland-clipboard = {
        enable = lib.mkEnableOption "wayland-clipboard";
    };

    config = lib.mkIf config.modules.wayland-clipboard.enable {

        home.packages = with pkgs; [
            wl-clipboard
        ];

        services.cliphist = {
            enable = true;
            allowImages = true;
        };

    };
}
