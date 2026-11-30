{ inputs, config, lib, pkgs, ... }: {

    options.modules.programs.discord = {
        enable = lib.mkEnableOption "programs.discord";
    };
    
    config = lib.mkIf config.modules.programs.discord.enable {
        
        home.packages = with pkgs; [
            discord
        ];

    };
}