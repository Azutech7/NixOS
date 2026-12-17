# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, pkgs, lib, host, ... }: {

    options.modules.services.glances = {
        enable = lib.mkEnableOption "services.glances";
    };

    config = lib.mkIf config.modules.services.glances.enable {

        services.glances = {
            enable = true;

            extraArgs = [
                "--webserver"
                "-B"
                "127.0.0.1"
            ];
        };

        services.caddy.virtualHosts = {

            "glances.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }
                reverse_proxy http://127.0.0.1:61208
            '';

        };

    };
}


