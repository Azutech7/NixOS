# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

	options.modules.common.storage.btrfs.auto-scrub = {
        enable = lib.mkEnableOption "common.storage.btrfs.auto-scrub";
    };

	config = lib.mkIf config.modules.common.storage.btrfs.auto-scrub.enable {

        services.btrfs.autoScrub = {
            enable = true;
            interval = "monthly";
            fileSystems = [ "/" ];
        };

    };
}
