{
  vim.lsp.enable = true;
  vim.lsp.formatOnSave = true;
  vim.binds.whichKey.register = {"<leader>l" = "lsp";};
  vim.lsp.otter-nvim.enable = true;
}
