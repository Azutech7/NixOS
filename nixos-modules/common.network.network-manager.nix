# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.common.network.network-manager = {
        enable = lib.mkEnableOption "common.network.network-manager";
    };

    config = lib.mkIf config.modules.common.network.network-manager.enable {

        networking = {
            networkmanager = {
                enable = true;
                wifi.macAddress = "random";
                wifi.scanRandMacAddress = true;

                dns = lib.mkDefault "default";
            };

            enableIPv6 = false;
            #preferIPv4 = true; #not a valid option

            nameservers = lib.mkDefault [
                "1.1.1.1"
                "8.8.8.8"
            ];
        };

    };
}
