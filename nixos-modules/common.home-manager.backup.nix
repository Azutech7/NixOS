# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.common.home-manager.backup = {
        enable = lib.mkEnableOption "common.home-manager.backup";
    };

    config = lib.mkIf config.modules.common.home-manager.backup.enable {
        
        home-manager = {
            backupFileExtension = "bak";
            overwriteBackup = true;
        };

    };
}
