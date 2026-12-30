# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.caddy = {
        enable = lib.mkEnableOption "services.caddy";
    };

    config = lib.mkIf config.modules.services.caddy.enable {

        services.caddy = {
            enable = true;
            
            package = pkgs.caddy.withPlugins {
                plugins = [
                    "github.com/caddy-dns/cloudflare@v0.2.4"
                ];
                hash = "sha256-rpvV/CHi6aqTqJbMtoSDuOUIENkhOdXwbOiXtOkJEmw=";
            };

            environmentFile = config.sops.templates."services/caddy.env".path;

            logFormat = ''
                level INFO
            '';
        };

        sops.secrets."services/caddy/cloudflare_api" = {};
        sops.templates."services/caddy.env" = {
            content = ''
                CLOUDFLARE_API_TOKEN=${config.sops.placeholder."services/caddy/cloudflare_api"}
            '';
            restartUnits = [ "caddy.service" ];
        };

    };
}
