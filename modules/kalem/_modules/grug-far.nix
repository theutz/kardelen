{
  config.vim.utility.grug-far-nvim.enable = true;

  config.vim.keymaps = [
    {
      key = "<leader>*";
      desc = "Search & Replace (GrugFar)";
      action = "<cmd>GrugFar<cr>";
      mode = ["n"];
    }
  ];
}
