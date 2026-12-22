{
  den.aspects.syncthing = {
    homeManager.services.syncthing = {
      # launchd agent running syncthing headless; web UI at 127.0.0.1:8384.
      # Uses ~/Library/Application Support/Syncthing, the same directory the
      # Syncthing.app cask used, so device identity, devices and folders carry
      # over. No `settings` yet: with none, home-manager doesn't install its
      # syncthing-init agent, so overrideDevices/overrideFolders never touch
      # the existing config.
      enable = true;
    };
  };
}
