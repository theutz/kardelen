{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    nh
    zellij
  ];
  nixpkgs.hostPlatform.system = "aarch64-darwin";
  system.stateVersion = 7;
}
