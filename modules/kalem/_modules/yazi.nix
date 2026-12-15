{
  config.vim.utility.yazi-nvim.enable = true;

  config.vim.keymaps = [
    {
      key = "<leader>e";
      action = "<cmd>Yazi<cr>";
      mode = ["n"];
      desc = "File Explorer (Yazi)";
    }
  ];
}
