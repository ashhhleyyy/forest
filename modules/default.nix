{ config, lib, ... }: {
  imports = [
    ./boot
    ./common
    ./profiles
    ./programs
    ./services
    ./tools
    ./util
  ];

  disabledModules = [ "services/networking/iocaine.nix" ];

  options.isDarwin = lib.mkOption {
    type = lib.types.bool;
  };

  config = {
    isDarwin = config.nixpkgs.hostPlatform == "aarch64-darwin";
  };
}
