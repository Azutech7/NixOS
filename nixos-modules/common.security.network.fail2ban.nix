# Copyright (C) 2026 Mason Heuberger (Azutech)
# SPDX-License-Identifier: AGPL-3.0-or-later

{ inputs, pkgs, lib, host, config, ... }: {

	options.modules.common.security.network.fail2ban = {
        enable = lib.mkEnableOption "common.security.network.fail2ban";
    };

	config = lib.mkIf config.modules.common.security.network.fail2ban.enable {
    
        services.fail2ban = {
            enable = true;
            maxretry = 5;

            ignoreIP = [
                # Whitelist some subnets
                #"10.0.0.0/8" "172.16.0.0/12" "192.168.0.0/16"
                #"8.8.8.8" # whitelist a specific IP
                #"nixos.wiki" # resolve the IP via DNS
            ];

            bantime = "24h"; # Ban IPs for one day on the first ban
            bantime-increment = {
                enable = true; # Enable increment of bantime after each violation
                formula = "ban.Time * math.exp(float(ban.Count+1)*banFactor)/math.exp(1*banFactor)";
                # multipliers = "1 2 4 8 16 32 64"; # Remove or comment out since formula is set
                maxtime = "168h"; # Do not ban for more than 1 week
                overalljails = true; # Calculate the bantime based on all the violations
            };

            jails = {
                
            };
        };

    };
}
