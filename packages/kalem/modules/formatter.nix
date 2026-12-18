{pkgs, ...}: {
  vim.extraPackages = [pkgs.keep-sorted];

  vim.formatter.conform-nvim = {
    enable = true;
    setupOpts = {
      formatters_by_ft = {
        # runs on every file type
        "*" = ["keep-sorted"];

        # runs only if no filetypes are matched
        "_" = [];
      };
    };
  };
}
