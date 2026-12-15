{
  xdg.enable = true;

  programs.bash.enable = true;

  programs.fish.enable = true;

  programs.nushell = {
    enable = true;
    settings = {
      show_banner = false;
      edit_mode = "vi";
    };
  };

  programs.zsh.enable = true;

  programs.direnv = {
    enable = true;
    config = {
      log_format = "-";
      log_filter = "^$";
    };

    enableGitIntegration = true;
    nix-direnv.enable = true;

    mise.enable = false;
  };

  programs.yazi.enable = true;
}
