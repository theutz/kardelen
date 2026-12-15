{
  lib,
  config,
  ...
}:
lib.mkIf (!config.vim.utility.yazi-nvim.enable)
{
  vim.utility.oil-nvim.enable = true;

  vim.keymaps = [
    {
      key = "<leader>e";
      action = "<cmd>Oil<cr>";
      desc = "Open File Explorer (Oil)";
      mode = ["n"];
    }
  ];
}
