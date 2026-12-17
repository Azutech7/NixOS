# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

    options.modules.common.accept-flake-config = {
        enable = lib.mkEnableOption "common.accept-flake-config";
    };

    config = lib.mkIf config.modules.common.accept-flake-config.enable {

        nix.settings.accept-flake-config = true;

    };
}
