{ inputs, config, lib, pkgs, ... }: {

    options.modules.programs.inkscape = {
        enable = lib.mkEnableOption "programs.inkscape";
    };
    
    config = lib.mkIf config.modules.programs.inkscape.enable {
        
        home.packages = with pkgs; [
            inkscape
        ];

    };
}