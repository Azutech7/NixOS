# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.common.security.network.firewall = {
        enable = lib.mkEnableOption "common.security.network.firewall";
    };

    config = lib.mkIf config.modules.common.security.network.firewall.enable {

        networking.firewall = {
            enable = lib.mkForce true;

            allowedUDPPorts = lib.mkDefault [];
            allowedTCPPorts = lib.mkDefault [];

            checkReversePath = "strict";
            allowPing = false; 
        };

    };
}
