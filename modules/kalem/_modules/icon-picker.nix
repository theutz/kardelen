{
  config.vim.utility.icon-picker.enable = true;

  config.vim.keymaps = [
    {
      key = "<leader>si";
      action = "<cmd>IconPickerNormal<cr>";
      mode = ["n"];
    }
  ];
}
