{pkgs, ...}: {
  vim.extraPlugins = {
    jjui-nvim = {package = pkgs.local.jjui-nvim;};
  };

  vim.extraPackages = with pkgs; [jujutsu jjui];

  vim.binds.whichKey.register."<leader>j" = "jujutsu";

  vim.keymaps = [
    {
      key = "<leader>jj";
      action = "<cmd>JJUI<cr>";
      desc = "JJUI";
      mode = ["n"];
    }
    {
      key = "<leader>jc";
      action = "<cmd>JJUICurrentFile<cr>";
      desc = "JJUI (Current File)";
      mode = ["n"];
    }
    {
      key = "<leader>jl";
      action = "<cmd>JJUIFilter<cr>";
      desc = "JJUI Log";
      mode = ["n"];
    }
    {
      key = "<leader>jf";
      action = "<cmd>JJUIFilterCurrentFile<cr>";
      desc = "JJUI Log (Current File)";
      mode = ["n"];
    }
    {
      key = "<leader>jg";
      action = "<Plug>(JJConfig)";
      desc = "Edit JJ Config";
      mode = ["n"];
    }
  ];
}
