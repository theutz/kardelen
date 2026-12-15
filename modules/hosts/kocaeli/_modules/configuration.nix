{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    nh
    zellij
  ];
  nixpkgs.hostPlatform.system = "aarch64-darwin";
  system.stateVersion = 7;

  security.pam.services = {
    sudo_local = {
      enable = true;
      touchIdAuth = true;
      watchIdAuth = true;
      reattach = true;
    };
  };
}
