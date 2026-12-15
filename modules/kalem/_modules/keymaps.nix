{
  config.vim.binds.whichKey.register = {
    "<leader>q" = "Quit & Session";
  };

  config.vim.keymaps = [
    {
      key = "<C-s>";
      mode = ["n" "x" "i" "s"];
      action = "<cmd>w<cr>";
      desc = "Save File";
    }
    {
      key = "<leader>qq";
      mode = ["n"];
      action = "<cmd>wqa<cr>";
      desc = "Save All & Quit";
    }
  ];
}
