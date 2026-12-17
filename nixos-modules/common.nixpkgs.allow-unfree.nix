# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

	options.modules.common.nixpkgs.allow-unfree = {
        enable = lib.mkEnableOption "common.nixpkgs.allow-unfree";
    };

	config = lib.mkIf config.modules.common.nixpkgs.allow-unfree.enable {

        nixpkgs.config.allowUnfree = true;

    };
}
