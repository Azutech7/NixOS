{ inputs, config, pkgs, lib, host, ... }: {

    options.modules.services.beszel = {
        enable = lib.mkEnableOption "services.beszel";
    };

    config = lib.mkIf config.modules.services.beszel.enable {

        

    };
}


