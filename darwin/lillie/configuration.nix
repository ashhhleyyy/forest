{ pkgs, ... }: {
  nix.settings.experimental-features = "nix-command flakes";
  system.stateVersion = 6;
  nixpkgs.hostPlatform = "aarch64-darwin";

  nix.package = pkgs.lix;

  environment.systemPackages = with pkgs; [
    openssh
  ];

  programs.fish.enable = true;
}
