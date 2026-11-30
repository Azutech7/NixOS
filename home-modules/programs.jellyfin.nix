{ inputs, config, lib, pkgs, ... }: {

    options.modules.programs.jellyfin = {
        enable = lib.mkEnableOption "programs.jellyfin";
    };
    
    config = lib.mkIf config.modules.programs.jellyfin.enable {
        
        home.packages = with pkgs; [
            jellyfin-media-player
        ];

    };
}