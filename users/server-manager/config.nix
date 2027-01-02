# NTS - add lic if modified

{ inputs, config, lib, pkgs, ... }: 

{
    modules = {
        sops.enable = true;
    };
}