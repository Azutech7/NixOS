# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, lib, pkgs, ... }: 

{
    options.modules.services.jellyfin = {
        enable = lib.mkEnableOption "services.jellyfin";
    };

    config = lib.mkIf config.modules.services.jellyfin.enable {

        virtualisation.oci-containers.containers.jellyfin = {
            image = "jellyfin/jellyfin:latest";
            autoStart = true;

            ports = [
                "127.0.0.1:8096:8096" # Default web UI port
            ];
            
            volumes = [
                "/var/lib/jellyfin/config:/config"
                "/var/lib/jellyfin/cache:/cache"
                "/var/lib/media/music:/media/music:ro" # Read-only access to host music folder
            ];
        };

    };
}
