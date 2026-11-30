{ inputs, config, lib, pkgs, ... }: {

    options.modules.programs.zoom = {
        enable = lib.mkEnableOption "programs.zoom";
    };
    
    config = lib.mkIf config.modules.programs.zoom.enable {
        
        home.packages = with pkgs; [
            zoom-us
        ];

    };
}