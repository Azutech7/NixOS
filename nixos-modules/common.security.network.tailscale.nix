# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, config, pkgs, lib, host, ... }: {

    options.modules.common.security.network.tailscale = {
        enable = lib.mkEnableOption "common.security.network.tailscale";
        host = lib.mkEnableOption "common.security.network.tailscale.host";
    };

    # Servers open with:
    # tailscale up --advertise-exit-node

    # Clients connect with:
    # sudo tailscale set --accept-dns=true
    # sudo tailscale up --exit-node=<exit-node-ip-or-name> --exit-node-allow-lan-access

    config = lib.mkMerge [
        # 1. Base Tailscale service
        (lib.mkIf config.modules.common.security.network.tailscale.enable {
            services.tailscale.enable = true;
            networking.firewall = {
                trustedInterfaces = [ "tailscale0" ];
            };
        })

        # 2. Host-specific routing & firewall settings | Mandatorily enables modules.common.security.network.tailscale.enable
        (lib.mkIf config.modules.common.security.network.tailscale.host {

            modules.common.security.network.tailscale.enable = lib.mkForce true;

            networking.firewall = {
                allowedUDPPorts = [ 41641 ];
            };

            boot.kernel.sysctl = {
                "net.ipv4.ip_forward" = 1;
                "net.ipv6.conf.all.forwarding" = 1;
            };
        })
    ];
}
