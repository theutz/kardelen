{pkgs, ...}: {
  vim.extraPlugins.diffbandit-nvim = {
    package = pkgs.local.diffbandit-nvim;
    setup = "require('diffbandit').setup({})";
  };

  # The native Rust core is fetched at runtime by `:DiffBandit native install`,
  # which a Nix-built plugin can't host; stay on the pure-Lua engine and skip
  # the probe.
  vim.globals.diffbandit_native = false;

  vim.binds.whichKey.register."<leader>d" = "diffbandit";

  vim.keymaps = [
    {
      key = "<leader>dd";
      action = "<cmd>DiffBandit git<cr>";
      desc = "Review changes";
      mode = ["n"];
    }
    {
      key = "<leader>df";
      action = "<cmd>DiffBandit current<cr>";
      desc = "Review current file";
      mode = ["n"];
    }
    {
      key = "<leader>dl";
      action = "<cmd>DiffBandit log<cr>";
      desc = "Log";
      mode = ["n"];
    }
    {
      key = "<leader>dm";
      action = "<cmd>DiffBandit menu<cr>";
      desc = "Menu";
      mode = ["n"];
    }
  ];
}
