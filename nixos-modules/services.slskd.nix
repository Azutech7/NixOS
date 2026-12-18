# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.slskd = {
        enable = lib.mkEnableOption "services.slskd";
    };

    config = lib.mkIf config.modules.services.slskd.enable {

        virtualisation.oci-containers.containers.slskd = {
            image = "slskd/slskd:latest";
            autoStart = true;

            ports = [
                "127.0.0.1:5030:5030"
                "127.0.0.1:5031:5031"
                "172.17.0.1:5030:5030" # Bridge for lidarr
            ];

            environment = {
                TZ = "America/Los_Angeles";
                SLSKD_WEB_BIND_ADDRESS = "127.0.0.1";
            };

            environmentFiles = [
                "/var/lib/slskd/secrets.env"
            ];

            volumes = [
                "/var/lib/slskd:/app"
                "/var/lib/media/downloads:/downloads"
            ];
        };

        systemd.services.clean-slskd-downloads = {
            description = "Clean old imported Lidarr staging downloads";
            serviceConfig = {
                Type = "oneshot";
                ExecStart = "${pkgs.findutils}/bin/find /var/lib/media/downloads/lidarr -mindepth 1 -mtime +1 -delete";
            };
        };

        systemd.timers.clean-slskd-downloads = {
            wantedBy = [
                "timers.target"
            ];

            timerConfig = {
                OnCalendar = "daily";
                Persistent = true;
            };
        };

        services.caddy.virtualHosts = {

            "slskd.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }
                reverse_proxy http://127.0.0.1:5030
            '';

        };

    };
}
