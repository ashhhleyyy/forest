{ pkgs, ... }: {
  nix.settings.experimental-features = "nix-command flakes";
  system.stateVersion = 6;
  nixpkgs.hostPlatform = "aarch64-darwin";

  nix.package = pkgs.lix;

  environment.systemPackages = with pkgs; [
    openssh
    awscli2
  ];

  users.users.lucy = {
    shell = pkgs.fish;
    home = "/Users/lucy";
  };

  environment.shells = [
    pkgs.fish
  ];

  fonts.packages = with pkgs; [
    (nerd-fonts.jetbrains-mono)
    maple-mono.NF
  ];

  security.pam.services.sudo_local.touchIdAuth = true;

  programs.fish.enable = true;
}
