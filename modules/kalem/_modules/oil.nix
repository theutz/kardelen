{
  config.vim.utility.oil-nvim.enable = true;

  config.vim.keymaps = [
    {
      key = "<leader>e";
      action = "<cmd>Oil<cr>";
      desc = "Open File Explorer (Oil)";
      mode = ["n"];
    }
  ];
}
