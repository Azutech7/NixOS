{ inputs, config, pkgs, lib, host, ... }: {

    options.modules.services.homepage = {
        enable = lib.mkEnableOption "services.homepage";
    };

    config = lib.mkIf config.modules.services.homepage.enable {

        

    };
}


