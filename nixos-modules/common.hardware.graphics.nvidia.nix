# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.common.hardware.graphics.nvidia = {
        enable = lib.mkEnableOption "common.hardware.graphics.nvidia";
    };

    config = lib.mkIf config.modules.common.hardware.graphics.nvidia.enable {

        hardware.nvidia = {
            open = false;
            package = config.boot.kernelPackages.nvidiaPackages.stable;

            modesetting.enable = true;
            nvidiaSettings = true;
        };

        services.xserver.videoDrivers = [
            "nvidia"
        ];

    };
}
