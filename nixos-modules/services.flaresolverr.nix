# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.flaresolverr = {
        enable = lib.mkEnableOption "services.flaresolverr";
    };

    config = lib.mkIf config.modules.services.flaresolverr.enable {

        virtualisation.oci-containers.containers.flaresolverr = {
            image = "ghcr.io/flaresolverr/flaresolverr:latest";
            autoStart = true;

            ports = [
                "127.0.0.1:8191:8191"
                "172.17.0.1:8191:8191"
            ];

            environment = {
                LOG_LEVEL = "info";
                TZ = "America/Los_Angeles";
            };
        };

    };
}
