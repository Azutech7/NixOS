{ inputs, config, lib, pkgs, ... }: {

    options.modules.programs.kdenlive = {
        enable = lib.mkEnableOption "programs.kdenlive";
    };
    
    config = lib.mkIf config.modules.programs.kdenlive.enable {
        
        home.packages = with pkgs; [
            kdePackages.kdenlive
            kdePackages.qtwayland
        ];

    };
}