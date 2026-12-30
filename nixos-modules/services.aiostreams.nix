# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.aiostreams = {
        enable = lib.mkEnableOption "services.aiostreams";
    };

    config = lib.mkIf config.modules.services.aiostreams.enable {

        virtualisation.oci-containers.backend = "docker";

        virtualisation.oci-containers.containers.aiostreams = {
            image = "ghcr.io/viren070/aiostreams:latest";
            autoStart = true;

            ports = [
                "127.0.0.1:3000:3000"
            ];

            # Prepare Locally:
            # sudo mkdir -p /var/lib/aiostreams && sudo tee /var/lib/aiostreams/secret.env > /dev/null <<EOF
            # > SECRET_KEY=$(sudo cat /var/lib/aiostreams/secret.env | grep SECRET_KEY | cut -d'=' -f2)
            # > BASE_URL=http://<LOCAL_SERVER_IP>:3000
            # > EOF
            # sudo chmod 755 /var/lib/aiostreams
            # sudo chmod 600 /var/lib/aiostreams/secret.env
            #
            # Update:
            # sudo docker pull ghcr.io/viren070/aiostreams:latest
            # sudo systemctl restart docker-aiostreams.service

            environment = {
                HOST = "0.0.0.0";
                PORT = "3000";

                BASE_URL = "https://aiostreams.azutech.cc";
                JELLYFIN_ENABLED = "true";
            };

            environmentFiles = [
                config.sops.templates."services/aiostreams/secrets.env".path
            ];

            volumes = [
                "/var/lib/aiostreams:/app/data"
            ];

            extraOptions = [
                "--memory=4g"
                "--memory-swappiness=0"
                "--cpus=2"
                "--ulimit=nofile=2048:4096"
                "--log-driver=journald" 
            ];
        };

        #networking.firewall.allowedTCPPorts = [ 3000 ]; #tailscale instead

        # tls { ca https://acme-staging-v02.api.letsencrypt.org/directory } if needed

        services.caddy.virtualHosts = {
            
            "aiostreams.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }
                reverse_proxy http://127.0.0.1:3000
            '';

            "jellyfin.azutech.cc".extraConfig = ''
                tls {
                    dns cloudflare {$CLOUDFLARE_API_TOKEN}
                }
                handle / { redir * /jellyfin 302 }
                handle { reverse_proxy http://127.0.0.1:3000 {
                    header_up X-Forwarded-Prefix /jellyfin
                }}
            '';

        };

        sops = {
            secrets = {
                "services/aiostreams/SECRET_KEY" = {};
                "services/aiostreams/AIOSTREAMS_AUTH" = {};
            };

            templates."services/aiostreams/secrets.env" = {
                content = ''
                    SECRET_KEY=${config.sops.placeholder."services/aiostreams/SECRET_KEY"}
                    AIOSTREAMS_AUTH=${config.sops.placeholder."services/aiostreams/AIOSTREAMS_AUTH"}
                '';

                restartUnits = [ "docker-aiostreams.service" ];
            };
        };

    };
}